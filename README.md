# Advent Of Code - Dart Template

This repo is a template for setting up a workable Advent Of Code repo using Dart. There are scripts to help with setting up days, fetching inputs, and submitting guesses. 2016 has been left as an example of what the structure will look like for any given year.

## Repo Setup

### Prerequisites

- [Dart](https://dart.dev/get-dart)
- [Just](https://github.com/casey/just)

### Install packages

Run `just install`

### Get your token

1. Sign into advent of code.
1. Get your session token
   1. It will say something like `Cookie: session=<part we want>`
1. Save it to your environment as `AOC_TOKEN=<your token>`

## Setup a puzzle

- `just setup-year <year>` does the inital setup for a new year. This will create a new year folder and add it to the main pubspec. It will also set up day 1 automatically
- `just setup <year> <day>` sets up subsequent days including fetching that day's input

Not every day has an example input, so you will need to fill those yourself.

**Note: day numbers should be zero padded to two digits**

## Testing your solution

Each day gets a corresponding test file. It comes with a test for the test input (you have to provide the input) and a skipped test for each solution part. You can add as many other test in the file as you like. All tests will be run before a submission and must pass or be skipped.

To run the tests, run `just test <year> <day>`.

## Running a day

If you just want to see the output

- `just run <year> <day>` runs the uncompiled code
- `just runc <year> <day>` runs the compiled version

## Submitting a day

Once you have a solution, run `just submit <year> <day>`. This will ensure the tests pass (any you made), check for this answer in any previous wrong guesses, and then submit the answer. If the answer was wrong, it will keep track of your guesses so you don't submit the same wrong guess twice.

## Timing your puzzles

- `just time <year> <day>` to time a specific day
- `just time-year <year>` to time a whole year

Either will run each day as a best of three runs and save the timings to a year specific readme. All timings are done against the compiled code.
