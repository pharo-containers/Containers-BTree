Class {
	#name : 'BaselineOfContainersBTree',
	#superclass : 'BaselineOf',
	#instVars : [
		'root'
	],
	#category : 'BaselineOfContainersBTree',
	#package : 'BaselineOfContainersBTree'
}

{ #category : 'baselines' }
BaselineOfContainersBTree >> baseline: spec [
	<baseline>
	
	spec for: #common do: [ 
		spec 
			package: 'Containers-BTree';
			package: 'Containers-BTree-Tests' with: [ spec requires: #('Containers-BTree') ].
		
		spec group: 'Core' with: #('Containers-BTree').
		spec group: 'Tests' with: #('Containers-BTree-Tests').
		spec group: 'default' with: #('Core' 'Tests').
	]
]
