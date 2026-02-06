Class {
	#name : 'BaselineOfSampleMoney',
	#superclass : 'BaselineOf',
	#category : 'BaselineOfSampleMoney'
}

{ #category : 'baselines' }
BaselineOfSampleMoney >> baseline: spec [

	<baseline>
	spec for: #common do: [
		spec
			package: 'SampleMoney';
			package: 'SampleMoney-Tests'
			with: [ spec requires: #( 'SampleMoney' ) ] ]
]
