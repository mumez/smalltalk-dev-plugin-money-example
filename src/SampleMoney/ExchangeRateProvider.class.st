"
I provide currency exchange rates and perform amount conversion between currencies.

I act as a singleton registry of exchange rates that Money instances
consult when performing cross-currency arithmetic or explicit conversion.

Responsibility:
- I store exchange rates keyed by directional currency pairs.
- I convert amounts from one currency to another using stored rates.
- I automatically derive the reverse rate when only one direction is registered.

Collaborators:
- Money: Money instances ask me to convert amounts during arithmetic and #convertTo:.

Public API:
- ExchangeRateProvider class>>#default - Returns the singleton instance (lazy-initialized).
- ExchangeRateProvider class>>#reset - Clears the singleton.
- #setRate:from:to: - Registers an exchange rate for a directed currency pair.
- #convert:from:to: - Converts an amount between currencies.
- #rateFrom:to: - Looks up the rate, falling back to the inverse.

Example:
  ExchangeRateProvider default setRate: 110 from: 'USD' to: 'JPY'.
  ExchangeRateProvider default convert: 5 from: 'USD' to: 'JPY'. ""Returns 550""

Internal Representation:
- rates: <Dictionary> - Maps 'SOURCE->TARGET' strings to numeric rate values.
- default (class-side): Holds the singleton instance.
"
Class {
	#name : 'ExchangeRateProvider',
	#superclass : 'Object',
	#instVars : [
		'rates'
	],
	#classInstVars : [
		'default'
	],
	#category : 'SampleMoney'
}

{ #category : 'accessing' }
ExchangeRateProvider class >> default [

	^ default ifNil: [ default := self new ]
]

{ #category : 'accessing' }
ExchangeRateProvider class >> default: anExchangeRateProvider [

	default := anExchangeRateProvider
]

{ #category : 'accessing' }
ExchangeRateProvider class >> reset [

	default := nil
]

{ #category : 'converting' }
ExchangeRateProvider >> convert: anAmount from: sourceCurrency to: targetCurrency [

	| rate |
	sourceCurrency = targetCurrency ifTrue: [ ^ anAmount ].
	rate := self rateFrom: sourceCurrency to: targetCurrency.
	^ anAmount * rate
]

{ #category : 'initialization' }
ExchangeRateProvider >> initialize [

	rates := Dictionary new
]

{ #category : 'accessing' }
ExchangeRateProvider >> rateFrom: sourceCurrency to: targetCurrency [

	| key |
	sourceCurrency = targetCurrency ifTrue: [ ^ 1 ].
	key := sourceCurrency , '->' , targetCurrency.
	^ rates
		at: key
		ifAbsent: [
			| reverseKey |
			reverseKey := targetCurrency , '->' , sourceCurrency.
			rates
				at: reverseKey
				ifPresent: [ :reverseRate | 1 / reverseRate ]
				ifAbsent: [
					Error signal:
						'No exchange rate defined from ' , sourceCurrency , ' to '
						, targetCurrency ] ]
]

{ #category : 'accessing' }
ExchangeRateProvider >> setRate: aRate from: sourceCurrency to: targetCurrency [

	| key |
	key := sourceCurrency , '->' , targetCurrency.
	rates at: key put: aRate
]
