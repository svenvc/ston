tests
testAssociationAsKey
	self assert: (self serialize: 1 -> (2 -> 3)) equals: '1:2:3'.
	self assert: (self serialize: (1 -> 2) -> 3) equals: 'Association{#key:1,#value:2}:3'.
	self assert: (self serialize: { (1 -> 'a') -> 1234 } asDictionary) equals: '{Association{#key:1,#value:''a''}:1234}'