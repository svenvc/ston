private
encodeKey: key value: value
	(jsonMode and: [ key isString not ])
		ifTrue: [ self error: 'JSON key names in objects must be strings' ].
	"The shorthand key:value is right associative, an association as key must be written explicitly"
	key class == STON associationClass
		ifTrue: [ self writeObject: key ]
		ifFalse: [ self nextPut: key ].
	self prettyPrintSpace.
	writeStream nextPut: $:.
	self prettyPrintSpace.
	self nextPut: value