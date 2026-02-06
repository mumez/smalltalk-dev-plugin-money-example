"
I verify the behavior of Money and its interaction with ExchangeRateProvider.

Responsibility:
- I test arithmetic operations on Money (addition, subtraction, multiplication, division).
- I test cross-currency arithmetic and explicit currency conversion.
- I test equality, inequality, and printing behavior.

Collaborators:
- Money: The class under test.
- ExchangeRateProvider: I configure exchange rates in setUp and reset them in tearDown.
"
Class {
	#name : 'MoneyTest',
	#superclass : 'TestCase',
	#category : 'SampleMoney-Tests'
}

{ #category : 'running' }
MoneyTest >> setUp [

	ExchangeRateProvider reset.
	ExchangeRateProvider default setRate: 110 from: 'USD' to: 'JPY'.
	ExchangeRateProvider default setRate: (1 / 1.1) from: 'USD' to: 'EUR'
]

{ #category : 'running' }
MoneyTest >> tearDown [

	ExchangeRateProvider reset
]

{ #category : 'tests' }
MoneyTest >> testAdditionSameCurrency [

	| a b result |
	a := Money amount: 100 currency: 'USD'.
	b := Money amount: 50 currency: 'USD'.
	result := a + b.
	self assert: result amount equals: 150.
	self assert: result currency equals: 'USD'
]

{ #category : 'tests' }
MoneyTest >> testAdditionDifferentCurrency [

	| usd jpy result |
	usd := Money amount: 1 currency: 'USD'.
	jpy := Money amount: 110 currency: 'JPY'.
	result := usd + jpy.
	self assert: result amount equals: 2.
	self assert: result currency equals: 'USD'
]

{ #category : 'tests' }
MoneyTest >> testSubtractionSameCurrency [

	| a b result |
	a := Money amount: 100 currency: 'USD'.
	b := Money amount: 30 currency: 'USD'.
	result := a - b.
	self assert: result amount equals: 70.
	self assert: result currency equals: 'USD'
]

{ #category : 'tests' }
MoneyTest >> testSubtractionDifferentCurrency [

	| usd jpy result |
	usd := Money amount: 10 currency: 'USD'.
	jpy := Money amount: 550 currency: 'JPY'.
	result := usd - jpy.
	self assert: result amount equals: 5.
	self assert: result currency equals: 'USD'
]

{ #category : 'tests' }
MoneyTest >> testMultiplication [

	| money result |
	money := Money amount: 50 currency: 'USD'.
	result := money * 3.
	self assert: result amount equals: 150.
	self assert: result currency equals: 'USD'
]

{ #category : 'tests' }
MoneyTest >> testDivision [

	| money result |
	money := Money amount: 150 currency: 'USD'.
	result := money / 3.
	self assert: result amount equals: 50.
	self assert: result currency equals: 'USD'
]

{ #category : 'tests' }
MoneyTest >> testConvertTo [

	| usd jpy |
	usd := Money amount: 1 currency: 'USD'.
	jpy := usd convertTo: 'JPY'.
	self assert: jpy amount equals: 110.
	self assert: jpy currency equals: 'JPY'
]

{ #category : 'tests' }
MoneyTest >> testEquality [

	| a b |
	a := Money amount: 100 currency: 'USD'.
	b := Money amount: 100 currency: 'USD'.
	self assert: a equals: b
]

{ #category : 'tests' }
MoneyTest >> testInequalityDifferentAmount [

	| a b |
	a := Money amount: 100 currency: 'USD'.
	b := Money amount: 200 currency: 'USD'.
	self deny: a = b
]

{ #category : 'tests' }
MoneyTest >> testInequalityDifferentCurrency [

	| a b |
	a := Money amount: 100 currency: 'USD'.
	b := Money amount: 100 currency: 'EUR'.
	self deny: a = b
]

{ #category : 'tests' }
MoneyTest >> testPrintOn [

	| money |
	money := Money amount: 42 currency: 'EUR'.
	self assert: money printString equals: '42 EUR'
]

{ #category : 'tests' }
MoneyTest >> testReverseExchangeRate [

	| jpy usd |
	jpy := Money amount: 110 currency: 'JPY'.
	usd := jpy convertTo: 'USD'.
	self assert: usd amount equals: 1.
	self assert: usd currency equals: 'USD'
]
