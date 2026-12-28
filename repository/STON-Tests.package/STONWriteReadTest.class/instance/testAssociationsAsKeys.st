tests
testAssociationsAsKeys
	| key |
	self serializeAndMaterialize: (1 -> 2) -> 3.
	self serializeAndMaterialize: 1 -> (2 -> 3).
	self serializeAndMaterialize: ((1 -> 2) -> 3) -> 4.
	self serializeAndMaterialize: (1 -> (2 -> 3)) -> (4 -> 5).
	self serializeAndMaterialize: (nil -> nil) -> nil.
	self serializeAndMaterialize: { (1 -> 'a') -> 1234 } asDictionary.
	self serializeAndMaterialize: { (1 -> 2) -> 3. (1 -> 4) -> 5 } asDictionary.
	self serializeAndMaterialize: { ((1 -> 2) -> 3) -> (4 -> 5) } asOrderedDictionary.
	self serializeAndMaterialize: (Bag withAll: { 1 -> 2. 1 -> 2. 1 -> 4 }).
	"The same association as key in two dictionaries is written as a reference"
	key := 1 -> #(2).
	self serializeAndMaterialize: { { key -> 3 } asDictionary. { key -> 4 } asDictionary }