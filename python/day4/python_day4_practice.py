# Data (starter file mein pehle se hai)
employees = [
    {"emp_id": 1,  "name": "Rahul Sharma",   "department": "Engineering", "salary": 95000, "city": "Bengaluru"},
    {"emp_id": 2,  "name": "Priya Singh",    "department": "Engineering", "salary": 82000, "city": "Pune"},
    {"emp_id": 3,  "name": "Amit Verma",     "department": "Engineering", "salary": 60000, "city": "Delhi"},
    {"emp_id": 4,  "name": "Neha Gupta",     "department": "Engineering", "salary": 55000, "city": "Hyderabad"},
    {"emp_id": 5,  "name": "Karan Mehta",    "department": "Sales",       "salary": 70000, "city": "Mumbai"},
    {"emp_id": 6,  "name": "Anjali Rao",     "department": "Sales",       "salary": 52000, "city": "Delhi"},
    {"emp_id": 7,  "name": "Vikram Joshi",   "department": "Sales",       "salary": 48000, "city": "Pune"},
    {"emp_id": 8,  "name": "Sneha Iyer",     "department": "Sales",       "salary": 65000, "city": "Chennai"},
    {"emp_id": 9,  "name": "Rohit Kumar",    "department": "HR",          "salary": 58000, "city": "Delhi"},
    {"emp_id": 10, "name": "Pooja Nair",     "department": "HR",          "salary": 45000, "city": "Kochi"},
    {"emp_id": 11, "name": "Manish Tiwari",  "department": "HR",          "salary": 42000, "city": "Lucknow"},
    {"emp_id": 12, "name": "Divya Reddy",    "department": "Finance",     "salary": 88000, "city": "Hyderabad"},
    {"emp_id": 13, "name": "Suresh Patil",   "department": "Finance",     "salary": 62000, "city": "Pune"},
    {"emp_id": 14, "name": "Kavita Das",     "department": "Finance",     "salary": 57000, "city": "Kolkata"},
    {"emp_id": 15, "name": "Arjun Malhotra", "department": "Marketing",   "salary": 72000, "city": "Mumbai"},
    {"emp_id": 16, "name": "Isha Kapoor",    "department": "Marketing",   "salary": 51000, "city": "Delhi"},
    {"emp_id": 17, "name": "Nikhil Bansal",  "department": "Marketing",   "salary": 47000, "city": "Jaipur"},
    {"emp_id": 18, "name": "Tanvi Shah",     "department": "Engineering", "salary": 78000, "city": "Ahmedabad"},
    {"emp_id": 19, "name": "Deepak Yadav",   "department": "Sales",       "salary": 44000, "city": None},
    {"emp_id": 20, "name": "Meera Pillai",   "department": "Engineering", "salary": 67000, "city": None},
]
order_customer_ids = [1, 2, 3, 1, 4, 5, 2, 6, 7, 1, 8, 3, 9, 10, 1, 11, 2, 12, 4, 5, 13, 6, 7, 9, 3]

def salary_band(salary):
    if salary >= 75000:
        return "High"
    elif salary >= 55000:
        return "Medium"
    else:
        return "Low"


# ===== PART A: Dict ke basics =====
# Q1
person = {"name": "Aman", "city": "Pune", "age": 25}
print(person["name"])                      # Aman
print(person.get("age"))                   # 25
print(person.get("salary"))                # None
print(person.get("salary", 0))             # 0
print(len(person))                         # 3

# Q2
# print(person["salary"])                  # KeyError: 'salary'
print(person.get("salary", "nahi hai"))    # nahi hai

# Q3
person["salary"] = 60000
person["age"] = 26
del person["city"]
print(person)                              # {'name': 'Aman', 'age': 26, 'salary': 60000}

# Q4
print("name" in person)                    # True
print("city" in person)                    # False
print(list(person.keys()))                 # ['name', 'age', 'salary']
print(list(person.values()))               # ['Aman', 26, 60000]
for key, value in person.items():
    print(f"{key}: {value}")

# Q5
text = "to be or not to be"
counts = {}
for word in text.split():
    counts[word] = counts.get(word, 0) + 1
print(counts)                              # {'to': 2, 'be': 2, 'or': 1, 'not': 1}

# Q6
letters = {}
for ch in "banana":
    letters[ch] = letters.get(ch, 0) + 1
print(letters)                             # {'b': 1, 'a': 3, 'n': 2}

# Q7
salary_of = {"Rahul": 95000, "Karan": 70000, "Rohit": 58000, "Divya": 88000, "Arjun": 72000}
print(max(salary_of, key=salary_of.get))   # Rahul
print(sorted(salary_of.items(), key=lambda item: item[1], reverse=True))
print(sum(salary_of.values()))             # 383000

# Q8
company = {
    "Rahul": {"dept": "Engineering", "salary": 95000},
    "Karan": {"dept": "Sales", "salary": 70000},
}
print(company["Karan"]["dept"])            # Sales
company["Divya"] = {"dept": "Finance", "salary": 88000}
print(company["Rahul"]["salary"] + company["Divya"]["salary"])   # 183000
print(len(company))                        # 3

# ===== PART B: Dict ki list aur GROUP BY =====
# Q9
print(employees[0]["name"])                # Rahul Sharma
print(len(employees))                      # 20
eng_names = []
for e in employees:
    if e["department"] == "Engineering":
        eng_names.append(e["name"])
print(eng_names)

# Q10
dept_count = {}
for e in employees:
    d = e["department"]
    dept_count[d] = dept_count.get(d, 0) + 1
print(dept_count)

# Q11
dept_total = {}
for e in employees:
    d = e["department"]
    dept_total[d] = dept_total.get(d, 0) + e["salary"]
print(dept_total)

# Q12
dept_avg = {}
for d in dept_total:
    dept_avg[d] = round(dept_total[d] / dept_count[d], 2)
print(dept_avg)

# Q13
dept_max = {}
for e in employees:
    d = e["department"]
    if d not in dept_max or e["salary"] > dept_max[d]:
        dept_max[d] = e["salary"]
print(dept_max)

# Q14
city_count = {}
for e in employees:
    c = e["city"]                          # None bhi ek key ban jaata hai
    city_count[c] = city_count.get(c, 0) + 1
print(len(city_count))                     # 12
print(city_count["Delhi"])                 # 4
print(city_count[None])                    # 2

# Q15
print(sorted(dept_total.items(), key=lambda item: item[1], reverse=True))
print(max(dept_total, key=dept_total.get)) # Engineering

# Q16
print([d for d in dept_avg if dept_avg[d] > 60000])   # ['Engineering', 'Finance']

# Q17
groups = {}
for e in employees:
    groups.setdefault(e["department"], []).append(e["name"])
print(groups["HR"])                        # ['Rohit Kumar', 'Pooja Nair', 'Manish Tiwari']
print(len(groups["Engineering"]))          # 6

# ===== PART C: Set =====
# Q18
a = [3, 1, 3, 2, 1, 4, 2, 5]
print(sorted(set(a)))                      # [1, 2, 3, 4, 5]
print(len(set(a)))                         # 5
print(len(a) - len(set(a)))                # 3

# Q19
print(len(set(e["department"] for e in employees)))                              # 5
print(len(set(e["city"] for e in employees)))                                    # 12
print(len(set(e["city"] for e in employees if e["city"] is not None)))           # 11

# Q20
x = {1, 2, 3, 4, 5}
y = {4, 5, 6, 7}
print(sorted(x | y))                       # [1, 2, 3, 4, 5, 6, 7]
print(sorted(x & y))                       # [4, 5]
print(sorted(x - y))                       # [1, 2, 3]
print(sorted(y - x))                       # [6, 7]
print(sorted(x ^ y))                       # [1, 2, 3, 6, 7]

# Q21
eng_cities = set(e["city"] for e in employees if e["department"] == "Engineering" and e["city"] is not None)
sales_cities = set(e["city"] for e in employees if e["department"] == "Sales" and e["city"] is not None)
print(sorted(eng_cities & sales_cities))   # ['Delhi', 'Pune']
print(sorted(eng_cities - sales_cities))   # ['Ahmedabad', 'Bengaluru', 'Hyderabad']
print(sorted(sales_cities - eng_cities))   # ['Chennai', 'Mumbai']

# Q22
all_customers = set(range(1, 16))
ordered = set(order_customer_ids)
print(sorted(all_customers - ordered))     # [14, 15]
print(len(ordered))                        # 13

# Q23
s = {1, 2, 3}
s.add(4)
s.add(2)                                   # pehle se hai, kuch nahi badla
s.remove(1)
s.discard(99)                              # nahi hai, par error nahi
print(sorted(s))                           # [2, 3, 4]
# s.remove(99)                             # KeyError: 99

# Q24
print(type({}))                            # <class 'dict'>
print(type(set()))                         # <class 'set'>
print(type({1}))                           # <class 'set'>

# ===== PART D: Comprehension =====
# Q25
print([n * n for n in range(1, 6)])                        # [1, 4, 9, 16, 25]
evens = [n for n in range(1, 21) if n % 2 == 0]
print(evens)                                               # [2, 4, 6, ..., 20]
print(len(evens))                                          # 10

# Q26
salaries = [e["salary"] for e in employees]
print(sum(salaries))                                       # 1238000
print([e["name"] for e in employees if e["salary"] > 75000])
# ['Rahul Sharma', 'Priya Singh', 'Divya Reddy', 'Tanvi Shah']

# Q27
marks = [35, 80, 40, 39, 90]
print(["Pass" if m >= 40 else "Fail" for m in marks])      # ['Fail', 'Pass', 'Pass', 'Fail', 'Pass']

# Q28
sales_salary = {e["name"]: e["salary"] for e in employees if e["department"] == "Sales"}
print(sales_salary)
by_id = {e["emp_id"]: e["name"] for e in employees}
print(by_id[12])                                           # Divya Reddy
print(by_id[20])                                           # Meera Pillai

# Q29
first_letters = {e["name"][0] for e in employees}
print(sorted(first_letters))     # ['A', 'D', 'I', 'K', 'M', 'N', 'P', 'R', 'S', 'T', 'V']
print(len(first_letters))                                  # 11

# Q30
bands = [salary_band(s) for s in salaries]
band_count = {}
for b in bands:
    band_count[b] = band_count.get(b, 0) + 1
print(band_count)                                          # {'High': 4, 'Medium': 9, 'Low': 7}

# Q31
nested = [[1, 2], [3, 4], [5]]
print([x for row in nested for x in row])                  # [1, 2, 3, 4, 5] 
