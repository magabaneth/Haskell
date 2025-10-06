-- HC1T1 - HC1T8 Practical Tasks in Haskell
-- Author: [Your Name]
-- Description: Demonstration of Haskell fundamentals (composition, purity, laziness, etc.)

import Data.List (sortBy)
import Data.Ord (comparing)

---------------------------------------
-- HC1T1: Function Composition
---------------------------------------
double :: Int -> Int
double x = x * 2

increment :: Int -> Int
increment x = x + 1

doubleThenIncrement :: Int -> Int
doubleThenIncrement = increment . double
-- Example: doubleThenIncrement 3 -> 7


---------------------------------------
-- HC1T2: Pure Function Example
---------------------------------------
circleArea :: Floating a => a -> a
circleArea r = pi * r * r
-- Example: circleArea 5 -> 78.5398


---------------------------------------
-- HC1T3: Check if Number > 18
---------------------------------------
greaterThan18 :: Int -> Bool
greaterThan18 x = x > 18
-- Example: greaterThan18 20 -> True


---------------------------------------
-- HC1T4: Compose Functions to Process Player Data
---------------------------------------
extractPlayers :: [(String, Int)] -> [String]
extractPlayers players = [name | (name, _) <- players]

sortByScore :: [(String, Int)] -> [(String, Int)]
sortByScore = sortBy (flip (comparing snd))

topThree :: [(String, Int)] -> [(String, Int)]
topThree players = take 3 players

getTopThreePlayers :: [(String, Int)] -> [String]
getTopThreePlayers = extractPlayers . topThree . sortByScore
-- Example: getTopThreePlayers [("John",10),("Mary",40),("Alex",30),("Sam",25)]


---------------------------------------
-- HC1T5: Laziness in Haskell
---------------------------------------
infiniteNumbers :: [Int]
infiniteNumbers = [1..]

takeFirstN :: Int -> [Int]
takeFirstN n = take n infiniteNumbers
-- Example: takeFirstN 5 -> [1,2,3,4,5]


---------------------------------------
-- HC1T6: Using Type Signatures
---------------------------------------
addNumbers :: Int -> Int -> Int
addNumbers x y = x + y
-- Example: addNumbers 4 6 -> 10


---------------------------------------
-- HC1T7: Fahrenheit to Celsius
---------------------------------------
fToC :: Floating a => a -> a
fToC f = (f - 32) * (5 / 9)
-- Example: fToC 212 -> 100


---------------------------------------
-- HC1T8: Higher-Order Function
---------------------------------------
applyTwice :: (a -> a) -> a -> a
applyTwice f x = f (f x)
-- Example: applyTwice (+3) 4 -> 10


---------------------------------------
-- MAIN FUNCTION (Demonstration)
---------------------------------------
main :: IO ()
main = do
    putStrLn "=== HC1T1: Function Composition ==="
    print (doubleThenIncrement 3)

    putStrLn "\n=== HC1T2: Pure Function (Circle Area) ==="
    print (circleArea 5)

    putStrLn "\n=== HC1T3: Check if Number > 18 ==="
    print (greaterThan18 20)
    print (greaterThan18 10)

    putStrLn "\n=== HC1T4: Get Top 3 Players ==="
    let players = [("John",10),("Mary",40),("Alex",30),("Sam",25)]
    print (getTopThreePlayers players)

    putStrLn "\n=== HC1T5: Laziness Example ==="
    print (takeFirstN 5)

    putStrLn "\n=== HC1T6: Add Two Numbers ==="
    print (addNumbers 4 6)

    putStrLn "\n=== HC1T7: Fahrenheit to Celsius ==="
    print (fToC 212)

    putStrLn "\n=== HC1T8: Apply Function Twice ==="
    print (applyTwice (+3) 4)
    print (applyTwice (*2) 5)
