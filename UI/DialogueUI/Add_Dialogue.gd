class_name AddDialogue
extends Resource

## What talking about
@export var text: String
## speaker animation
@export var animation: Animation
## ID of next text in Dialogue array
@export var next_dialogue: int
## if player can answer is true, if not false
@export var answer: bool
## ID of answer in Answers array
@export var answer_number: int
