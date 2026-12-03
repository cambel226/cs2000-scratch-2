#level advanced 
clicks = 0

def track_click():
    global clicks
    clicks = clicks + 1
    return clicks

print(track_click())
print(track_click())

x = 5
y = 10

def f1():
    global x, y
    temp = x
    x = y
    y = temp
    print("In f1: x = ", x, ", y = ", y)

print("Before f1: x = ", x, ", y = ", y)
f1()
print("After f1: x = ", x, ", y = ", y)


value = 10

def process(value):
    value = value * 2
    print("Inside function:", value)
    return value

result = process(5)
print("Result:", result)
print("Global value:", value)

#Result: 10 
#Global value : 10


#Design a Python function calculate_year that takes a number of credits completed and returns the academic status based on these boundaries:

def calculate_year(credits: int) -> str:
    """determines NU year based on credits completed"""
    if credits < 32:
        return "freshman"
    elif credits < 64:
        return "sophomore"
    elif credits < 96:
        return "junior"
    else:
        return "senior"

assert(calculate_year(20)) == "freshman"
assert(calculate_year(32)) == "sophomore"
assert(calculate_year(64)) == "junior"
assert(calculate_year(100)) == "senior"


#credits < 32: freshman
#32 ≤ credits < 64: sophomore
#64 ≤ credits < 96: junior
#credits >= 96: senior
#Note: test asserts may be written without wrapping test functions.

#Design a function convert_to_usd that takes an amount of money and a currency ("EUD", "CAD", or "INR") 
#and returns the equivalent amount of US dollars (USD). Assume:

#1 EUR is 1.15 USD
#1 CAD is 0.70 USD
#1 INR is 0.01 USD
#Note: test asserts may be written without wrapping test functions.

def convert_to_usd(amount : float, currency_type: str) -> float: 
    """..."""
    if currency_type == "EUD": 
        return amount * 1.15
    elif currency_type == "CAN" : 
        return amount * 0.70
    else: 
        return amount * 0.01 
 
    assert(convert_to_usd(5.25, "EUD")) == 6.0375
    assert(convert_to_usd(1.00, "CAN")) == 0.70 


#Design a Python function list_of_squares that takes a list of number and returns a list of the squares of the numbers. 
#You must use for ... in ... loop.

def list_of_squares(numbers: list[float]) -> list[float]:
    """..."""
    result = []
    for num in numbers: 
        result = result + [num * num]
    return result 


assert list_of_squares([]) == []
assert list_of_squares([1, 2]) == [1, 4]

#Design a Python function has_positive that takes a list of number and returns true if at least one number in the list is positive, 
#false if none are. You must use for ... in ... loop.
#Note: test asserts may be written without wrapping test functions, for space.

def function_has_positive(numberys : list[float]) -> bool: 
    """..."""
    for num in numberys:
        if num > 0:
            return True
    return False

assert function_has_positive([-2, 0, 5, -1]) == True
assert function_has_positive([-5, -2, 0]) == False
assert function_has_positive([]) == False


#Design a Python function remove_consecutive that takes a list and returns a new list
#with consecutive duplicate elements reduced to single occurrences. You must use for ... in ... loop.
#Note: test asserts may be written without wrapping test functions, for space.

def remove_consecutive(items: list) -> list:
    """Returns a new list with consecutive duplicate elements reduced to single occurrences."""
    if len(items) == 0:
        return []

    result = [items[0]]
    for item in items[1:]:
        if item != result[-1]:
            result.append(item)
    return result


#Design a Python function calculate_bonus that takes years of service and performance rating, 
#and returns the bonus percentage (0-13):

#"excellent" rating: 10% base bonus
#"good" rating: 5% base bonus
#"satisfactory" rating: 2% base bonus
#"needs improvement" rating: 0% bonus
#Employees with 5+ years of service get an additional 3% bonus (added to base bonus)

def calculate_bonus(years_of_service : int, performance_rating : str) -> float: 
    """..."""
        if performance_rating == "excellent": 
            bonus + 10 
        elif performance_rating == "good": 
            bonus + 5
        elif performance_rating == "satisfactory": 
            bonus + 2 
        else: 
            bonus 

        if years_of_service >= 5: 
            bonus + 3 
        
        return bonus 

