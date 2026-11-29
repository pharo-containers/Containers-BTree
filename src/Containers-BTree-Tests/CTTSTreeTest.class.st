Class {
	#name : 'CTTSTreeTest',
	#superclass : 'TestCase',
	#instVars : [
		'tree',
		'empty'
	],
	#category : 'Containers-BTree-Tests',
	#package : 'Containers-BTree-Tests'
}

{ #category : 'running' }
CTTSTreeTest >> setUp [
	tree := CTTSTree new.
	self words shuffled do: [:ea | tree at: ea put: ea asUppercase].
	empty := CTTSTree new.
]

{ #category : 'tests' }
CTTSTreeTest >> testAddAndRetrieve [
	| newTree |
	newTree := CTTSTree new.
	newTree at: 'test' put: 'TEST'.
	self assert: (newTree at: 'test') = 'TEST'.
	newTree at: 'testing' put: 'TESTING'.
	self assert: (newTree at: 'testing') = 'TESTING'.
	self assert: (newTree at: 'test') = 'TEST'.
	self assert: (newTree at: 'nonexistent' ifAbsent: [nil]) isNil
]

{ #category : 'tests' }
CTTSTreeTest >> testAt [
	self assert: (tree at: 'abear') = 'ABEAR'.
	self assert: (tree at: 'abelmosk') = 'ABELMOSK'.
	self assert: (tree at: 'abracadabra' ifAbsent: [42]) = 42.
	self assert: (tree at: '' ifAbsent: [42]) = 42.
	self assert: (empty at: 'foo' ifAbsent: [42]) = 42 
]

{ #category : 'tests' }
CTTSTreeTest >> testDo [
	| values expectedValues |
	values := OrderedCollection new.
	tree do: [:ea | values add: ea].
	
	expectedValues := self words collect: [:ea | ea asUppercase] as: OrderedCollection.
	self assert: values asSet = expectedValues asSet.
	
	values := OrderedCollection new.
	empty do: [:ea | values add: ea].
	self assert: values isEmpty
]

{ #category : 'tests' }
CTTSTreeTest >> testEmptyString [
	| newTree |
	newTree := CTTSTree new.
	newTree at: '' put: 'EMPTY'.
	self assert: (newTree at: '') = 'EMPTY'.
	newTree at: 'foo' put: 'FOO'.
	self assert: (newTree at: '') = 'EMPTY'.
	self assert: (newTree at: 'foo') = 'FOO'.
	self assert: (newTree at: 'bar' ifAbsent: [nil]) isNil
]

{ #category : 'tests' }
CTTSTreeTest >> testKeys [
	| keys expectedKeys |
	keys := tree keys.
	expectedKeys := self words.
	self assert: keys asSet = expectedKeys asSet.
	
	keys := empty keys.
	self assert: keys isEmpty
]

{ #category : 'tests' }
CTTSTreeTest >> testKeysAndValuesDo [
	| keys values expectedKeys expectedValues |
	keys := OrderedCollection new.
	values := OrderedCollection new.
	tree keysAndValuesDo: [:k :v | keys add: k. values add: v].
	
	expectedKeys := self words asOrderedCollection.
	expectedValues := self words collect: [:ea | ea asUppercase] as: OrderedCollection.
	
	self assert: keys asSet = expectedKeys asSet.
	self assert: values asSet = expectedValues asSet.
	
	keys := OrderedCollection new.
	empty keysAndValuesDo: [:k :v | keys add: k].
	self assert: keys isEmpty
]

{ #category : 'tests' }
CTTSTreeTest >> testMatch [
	self assert: (tree matchesForString: 'abea' distance: 1) asSet = #(ABEAM ABEAR ABED ABEL ABET ABE) asSet.
	self assert: (tree matchesForString: 'abel' distance: 2) asSet = #(ABELIA ABEAM ABEAR) asSet.
	self assert: (tree matchesForString: 'abel' distance: 0) = #(ABEL).
	self assert: (tree matchesForString: '' distance: 1) = #().
	self assert: (empty matchesForString: 'foo' distance: 0) = #()
]

{ #category : 'tests' }
CTTSTreeTest >> testMatchesForPrefix [
	self assert: (tree matchesForPrefix: 'abet') asSet equals: #(ABET ABETMENT) asSet.
	self assert: (tree matchesForPrefix: 'abelm') asSet equals: #(ABELMOSCHUS ABELMOSK) asSet.
	self assert: (tree matchesForPrefix: '') asSet equals: (self words asSet collect: [ :each | each asUppercase ]).
	self assert: (tree matchesForPrefix: 'xyz') isEmpty.
	self assert: (empty matchesForPrefix: 'abe') isEmpty
]

{ #category : 'tests' }
CTTSTreeTest >> testMatchesForStringWithLimit [
	| matches |
	matches := OrderedCollection new.
	tree matchesForString: 'abea' distance: 1 limitNodes: 3 do: [ :each | matches add: each ].
	self assert: matches size <= 3.
	self assert: (matches allSatisfy: [ :each | #('ABEAM' 'ABEAR' 'ABED' 'ABEL' 'ABET' 'ABE') includes: each ]).
	matches := OrderedCollection new.
	empty matchesForString: 'foo' distance: 1 limitNodes: 5 do: [ :each | matches add: each ].
	self assert: matches isEmpty
]

{ #category : 'tests' }
CTTSTreeTest >> testRemoveAll [
	| newTree |
	newTree := CTTSTree new.
	self words do: [ :each | newTree at: each put: each asUppercase ].
	self words asSet do: [ :each | newTree removeKey: each ].
	self words do: [ :each | self assert: (newTree at: each ifAbsent: [ nil ]) isNil ].
	newTree at: '' put: 'EMPTY'.
	newTree removeKey: ''.
	self assert: (newTree at: '' ifAbsent: [ nil ]) isNil
]

{ #category : 'tests' }
CTTSTreeTest >> testRemoveKey [
	| newTree |
	newTree := CTTSTree new.
	newTree at: 'foo' put: 'FOO'.
	newTree at: 'foobar' put: 'FOOBAR'.
	
	newTree removeKey: 'foo'.
	self assert: (newTree at: 'foo' ifAbsent: [nil]) isNil.
	self assert: (newTree at: 'foobar') = 'FOOBAR'.
	
	newTree removeKey: 'foobar'.
	self assert: (newTree at: 'foobar' ifAbsent: [nil]) isNil.
	
	self should: [newTree removeKey: 'nonexistent'] raise: Error.
	self assert: (newTree at: 'nonexistent' ifAbsent: [42]) = 42
]

{ #category : 'tests' }
CTTSTreeTest >> testValues [
	| values expectedValues |
	values := tree values.
	expectedValues := self words collect: [:ea | ea asUppercase].
	self assert: values asSet = expectedValues asSet.
	
	values := empty values.
	self assert: values isEmpty
]

{ #category : 'accessing' }
CTTSTreeTest >> words [
	^ #(
abe
abeam
abear
abearance
abecedarian
abecedarium
abecedary
abed
abeigh
abel
abele
abelia
abelian
abelicea
abelite
abelite
abelmoschus
abelmosk
abelonian
abeltree
abencerrages
abenteric
abepithymia
aberdeen
aberdevine
aberdonian
aberia
aberrance
aberrancy
aberrant
aberrate
aberration
aberrational
aberrator
aberrometer
aberroscope
aberuncator
abet
abetment) 

]
