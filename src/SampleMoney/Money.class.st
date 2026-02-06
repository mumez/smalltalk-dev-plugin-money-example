"
I represent a monetary value with a specific currency.

I support arithmetic operations (addition, subtraction, multiplication,
division) and automatic currency conversion when operating on Money
instances with different currencies.

Responsibility:
- I hold a numeric amount paired with a currency identifier.
- I perform arithmetic while preserving currency semantics.
- I delegate cross-currency conversion to ExchangeRateProvider.
- I provide value-based equality (same amount and same currency).

Collaborators:
- ExchangeRateProvider: I ask it to convert amounts when arithmetic
  involves mixed currencies, or when I am explicitly converted via #convertTo:.

Public API:
- Money class>>#amount:currency: - Creates a new Money.
- #+ #- - Add/subtract Money values, converting currency if needed.
- #* #/ - Multiply/divide the amount by a scalar.
- #convertTo: - Returns a new Money converted to the target currency.

Example:
  usd := Money amount: 100 currency: 'USD'.
  jpy := Money amount: 11000 currency: 'JPY'.
  (usd + jpy) amount. ""Returns 200 (if 1 USD = 110 JPY)""

Internal Representation:
- amount: <Number> - The monetary value.
- currency: <String> - The currency identifier (e.g. 'USD', 'EUR', 'JPY').
"
Class {
	#name : 'Money',
	#superclass : 'Object',
	#instVars : [
		'amount',
		'currency'
	],
	#category : 'SampleMoney'
}

{ #category : 'instance creation' }
Money class >> amount: anAmount currency: aCurrencyString [

	^ self new
		amount: anAmount;
		currency: aCurrencyString;
		yourself
]

{ #category : 'arithmetic' }
Money >> + aMoney [

	| convertedAmount |
	currency = aMoney currency ifTrue: [
		^ self class amount: amount + aMoney amount currency: currency ].
	convertedAmount := ExchangeRateProvider default
		convert: aMoney amount
		from: aMoney currency
		to: currency.
	^ self class amount: amount + convertedAmount currency: currency
]

{ #category : 'arithmetic' }
Money >> - aMoney [

	| convertedAmount |
	currency = aMoney currency ifTrue: [
		^ self class amount: amount - aMoney amount currency: currency ].
	convertedAmount := ExchangeRateProvider default
		convert: aMoney amount
		from: aMoney currency
		to: currency.
	^ self class amount: amount - convertedAmount currency: currency
]

{ #category : 'arithmetic' }
Money >> * aNumber [

	^ self class amount: amount * aNumber currency: currency
]

{ #category : 'arithmetic' }
Money >> / aNumber [

	^ self class amount: amount / aNumber currency: currency
]

{ #category : 'comparing' }
Money >> = anObject [

	self == anObject ifTrue: [ ^ true ].
	self class = anObject class ifFalse: [ ^ false ].
	^ amount = anObject amount and: [ currency = anObject currency ]
]

{ #category : 'accessing' }
Money >> amount [

	^ amount
]

{ #category : 'accessing' }
Money >> amount: anAmount [

	amount := anAmount
]

{ #category : 'converting' }
Money >> convertTo: aCurrencyString [

	| convertedAmount |
	currency = aCurrencyString ifTrue: [ ^ self copy ].
	convertedAmount := ExchangeRateProvider default
		convert: amount
		from: currency
		to: aCurrencyString.
	^ self class amount: convertedAmount currency: aCurrencyString
]

{ #category : 'accessing' }
Money >> currency [

	^ currency
]

{ #category : 'accessing' }
Money >> currency: aCurrencyString [

	currency := aCurrencyString
]

{ #category : 'comparing' }
Money >> hash [

	^ amount hash bitXor: currency hash
]

{ #category : 'printing' }
Money >> printOn: aStream [

	aStream
		print: amount;
		space;
		nextPutAll: currency
]
