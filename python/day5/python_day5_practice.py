import csv
import json

# ===== PART A: Strings ki safai =====
# Q1
s = "  Data Engineer  "
print(len(s))                              # 17
print(s.strip())                           # Data Engineer
print(len(s.strip()))                      # 13
print(s.strip().lower())                   # data engineer
print(s.strip().upper())                   # DATA ENGINEER
print("data engineer".title())             # Data Engineer

# Q2
name = "rAHUL sHARMA"
print(name.title())                        # Rahul Sharma
print(name.capitalize())                   # Rahul sharma

# Q3
print("2026-11-24".replace("-", "/"))      # 2026/11/24
t = "Rs. 1,50,000"
c = t.replace("Rs.", "").replace(",", "").strip()
print(int(c))                              # 150000
t2 = "₹ 1,200"
print(int(t2.replace("₹", "").replace(",", "").strip()))   # 1200

# Q4
raw = "Delhi, Pune,  Mumbai"
parts = raw.split(",")
print(parts)                               # ['Delhi', ' Pune', '  Mumbai']
cleaned_parts = [p.strip() for p in parts]
print(cleaned_parts)                       # ['Delhi', 'Pune', 'Mumbai']
print(", ".join(cleaned_parts))            # Delhi, Pune, Mumbai

# Q5
print(" ".join("Rahul    Kumar   Sharma".split()))   # Rahul Kumar Sharma

# Q6
d = "2026-11-24"
print(d[:4], d[5:7], d[8:])                # 2026 11 24
year, month, day = [int(p) for p in d.split("-")]
print(year, month, day)                    # 2026 11 24

# Q7
email = "riya.sharma@example.com"
print(email.endswith(".com"))              # True
print(email.startswith("riya"))            # True
print(email.find("@"))                     # 11
print(email.split("@")[1])                 # example.com
print(email.split("@")[0])                 # riya.sharma
print(email.count("."))                    # 2

# Q8
print("12345".isdigit())                   # True
print("12a45".isdigit())                   # False
print("Pune".isalpha())                    # True
print("Pune1".isalpha())                   # False
print("".isdigit())                        # False

# Q9
print("42".zfill(5))                       # 00042
print(f"EMP{7:04d}")                       # EMP0007
print(f"EMP{125:04d}")                     # EMP0125

# Q10
s = "hello"
# s[0] = "H"                               # TypeError: 'str' object does not support item assignment
print(s.upper())                           # HELLO
print(s)                                   # hello

# Q11
def clean_name(text):
    return " ".join(text.split()).title()

print(clean_name("  rAHUL   sHARMA "))     # Rahul Sharma
print(clean_name("ANJALI rao"))            # Anjali Rao
print(repr(clean_name("   ")))             # ''

# Q12
def clean_amount(text):
    cleaned = text.replace("₹", "").replace("Rs.", "").replace(",", "").strip()
    if cleaned == "":
        return None
    return int(cleaned)

print(clean_amount("₹ 1,200"))             # 1200
print(clean_amount("Rs. 1,50,000"))        # 150000
print(clean_amount("  2500 "))             # 2500
print(clean_amount(""))                    # None

# Q13
def valid_email(email):
    parts = email.split("@")
    return len(parts) == 2 and parts[0] != "" and "." in parts[1]

print(valid_email("riya@example.com"))     # True
print(valid_email("riya@example"))         # False
print(valid_email("riya.example.com"))     # False
print(valid_email("@example.com"))         # False
print(valid_email("a@b@c.com"))            # False

# Q14
words = "the cat and the hat and the bat".split()
freq = {}
for w in words:
    freq[w] = freq.get(w, 0) + 1
print(freq)                                # {'the': 3, 'cat': 1, 'and': 2, 'hat': 1, 'bat': 1}


  # ===== PART B: Text files =====
# Q15
with open("notes.txt", "w", encoding="utf-8") as f:
    f.write("Hello Data Engineer\n")
    f.write("Python Day 5\n")
    f.write("File handling\n")

with open("notes.txt", "r", encoding="utf-8") as f:
    content = f.read()
print(content)
print(len(content.splitlines()))           # 3

with open("notes.txt", "a", encoding="utf-8") as f:
    f.write("Line 4\n")

with open("notes.txt", "r", encoding="utf-8") as f:
    lines = f.readlines()
print(len(lines))                          # 4
for i, line in enumerate(lines, start=1):
    print(f"{i}: {line.strip()}")

with open("notes.txt", "w", encoding="utf-8") as f:     # purana sab mit jata hai
    f.write("Fresh start\n")
with open("notes.txt", "r", encoding="utf-8") as f:
    print(len(f.readlines()))              # 1

# Q16
with open("employees.csv", "r", encoding="utf-8") as f:
    lines = f.readlines()
print(len(lines))                          # 21
print(lines[0].strip())                    # emp_id,name,department,salary,city,hire_date
print(lines[1].strip().split(","))         # ['1', 'Rahul Sharma', 'Engineering', '95000', 'Bengaluru', '2020-03-15']

# Q17
# open("nahi_hai.txt")                     # FileNotFoundError: [Errno 2] No such file or directory: 'nahi_hai.txt'


# ===== PART C: CSV =====
# Q18
with open("employees.csv", newline="", encoding="utf-8") as f:
    reader = csv.reader(f)
    header = next(reader)
    rows = list(reader)
print(header)                              # ['emp_id', 'name', 'department', 'salary', 'city', 'hire_date']
print(len(rows))                           # 20
print(rows[0])                             # ['1', 'Rahul Sharma', 'Engineering', '95000', 'Bengaluru', '2020-03-15']

# Q19
with open("employees.csv", newline="", encoding="utf-8") as f:
    rows = list(csv.DictReader(f))
print(len(rows))                           # 20
print(rows[0]["name"])                     # Rahul Sharma
print(type(rows[0]["salary"]))             # <class 'str'>
print(sum(int(r["salary"]) for r in rows)) # 1238000

# Q20
employees = []
for r in rows:
    employees.append({
        "emp_id": int(r["emp_id"]),
        "name": r["name"],
        "department": r["department"],
        "salary": int(r["salary"]),
        "city": r["city"] if r["city"] != "" else None,
        "hire_date": r["hire_date"],
    })
print(employees[18]["city"])               # None
print(sum(1 for e in employees if e["city"] is None))   # 2
print(type(employees[0]["emp_id"]))        # <class 'int'>

# Q21
dept_count = {}
dept_total = {}
for e in employees:
    d = e["department"]
    dept_count[d] = dept_count.get(d, 0) + 1
    dept_total[d] = dept_total.get(d, 0) + e["salary"]
print(dept_count)    # {'Engineering': 6, 'Sales': 5, 'HR': 3, 'Finance': 3, 'Marketing': 3}
print(dept_total)    # {'Engineering': 437000, 'Sales': 279000, 'HR': 145000, 'Finance': 207000, 'Marketing': 170000}

# Q22
high = [e for e in employees if e["salary"] > 75000]
with open("high_paid.csv", "w", newline="", encoding="utf-8") as f:
    writer = csv.DictWriter(f, fieldnames=["name", "department", "salary"])
    writer.writeheader()
    for e in high:
        writer.writerow({"name": e["name"], "department": e["department"], "salary": e["salary"]})
with open("high_paid.csv", encoding="utf-8") as f:
    lines = f.readlines()
print(len(lines))                          # 5
print(lines[1].strip())                    # Rahul Sharma,Engineering,95000

# Q23
with open("dept_summary.csv", "w", newline="", encoding="utf-8") as f:
    writer = csv.DictWriter(f, fieldnames=["department", "employee_count", "total_salary", "avg_salary"])
    writer.writeheader()
    for d in dept_count:
        writer.writerow({
            "department": d,
            "employee_count": dept_count[d],
            "total_salary": dept_total[d],
            "avg_salary": f"{dept_total[d] / dept_count[d]:.2f}",
        })

# ===== PART D: Gandi CSV ki safai (mini ETL) =====
def clean_email(text):
    e = text.strip().lower()
    return e if e != "" else None

country_map = {"india": "India", "usa": "USA", "uk": "UK"}

def clean_country(text):
    return country_map.get(text.strip().lower())      # pata na ho to None

def is_valid(email):
    return email is not None and valid_email(email)

# Q24
with open("customers_dirty.csv", newline="", encoding="utf-8") as f:
    dirty = list(csv.DictReader(f))
print(len(dirty))                          # 10
print(repr(dirty[0]["name"]))              # '  rahul sharma '
print(repr(dirty[1]["country"]))           # ' INDIA '
print(repr(dirty[0]["amount"]))            # '₹ 1,200'

# Q25
cleaned = []
for r in dirty:
    cleaned.append({
        "id": int(r["id"]),
        "name": clean_name(r["name"]),
        "email": clean_email(r["email"]),
        "country": clean_country(r["country"]),
        "amount": clean_amount(r["amount"]),
    })
print(cleaned[0])   # {'id': 1, 'name': 'Rahul Sharma', 'email': 'rahul@example.com', 'country': 'India', 'amount': 1200}
print(cleaned[3])   # {'id': 4, 'name': 'Neha Gupta', 'email': None, 'country': 'India', 'amount': 300}
print(cleaned[6])   # {'id': 7, 'name': 'Anjali Rao', 'email': 'anjali@example.com', 'country': 'India', 'amount': None}

# Q26
invalid_ids = [c["id"] for c in cleaned if not is_valid(c["email"])]
print("valid:", len(cleaned) - len(invalid_ids))   # valid: 7
print("invalid ids:", invalid_ids)                 # invalid ids: [3, 4, 8]

# Q27
seen = set()
unique = []
removed = []
for c in cleaned:
    key = (c["name"], c["email"])
    if key in seen:
        removed.append(c["id"])
    else:
        seen.add(key)
        unique.append(c)
print(len(unique))                         # 9
print("removed ids:", removed)             # removed ids: [6]

# Q28
total_after = sum(c["amount"] for c in unique if c["amount"] is not None)
total_before = sum(c["amount"] for c in cleaned if c["amount"] is not None)
print(total_after)                         # 8780
print(total_before)                        # 9630
country_count = {}
for c in unique:
    country_count[c["country"]] = country_count.get(c["country"], 0) + 1
print(country_count)                       # {'India': 5, 'USA': 2, 'UK': 2}

# Q29
with open("customers_clean.csv", "w", newline="", encoding="utf-8") as f:
    writer = csv.DictWriter(f, fieldnames=["id", "name", "email", "country", "amount"])
    writer.writeheader()
    writer.writerows(unique)
with open("customers_clean.csv", newline="", encoding="utf-8") as f:
    lines = f.readlines()
print(len(lines))                          # 10
with open("customers_clean.csv", newline="", encoding="utf-8") as f:
    reader = csv.reader(f)
    next(reader)
    print(next(reader))                    # ['1', 'Rahul Sharma', 'rahul@example.com', 'India', '1200']

# ===== PART E: JSON =====
# Q30
text = '{"name": "Aman", "age": 25, "skills": ["SQL", "Python"], "married": false, "manager": null}'
data = json.loads(text)
print(type(data))                          # <class 'dict'>
print(data["skills"][1])                   # Python
print(data["married"])                     # False
print(data["manager"])                     # None
print(json.dumps(data) == text)            # True

# Q31
with open("company.json", encoding="utf-8") as f:
    company = json.load(f)
departments = company["departments"]
print(company["company"])                  # DataCorp
print(company["founded"])                  # 2015
print(company["is_active"])                # True
print(company["ceo"])                      # None
print(len(departments))                    # 6
print([d["name"] for d in departments])    # ['Engineering', 'Sales', 'HR', 'Finance', 'Marketing', 'Legal']
print(sum(d["budget"] for d in departments))                          # 15000000
print([d["name"] for d in departments if d["location"] == "Mumbai"])  # ['Sales', 'Marketing']
print([d["name"] for d in departments if d["budget"] > 2500000])      # ['Engineering', 'Sales']
print(company["offices"]["USA"])           # []

# Q32
summary = []
for d in dept_count:
    summary.append({
        "department": d,
        "employee_count": dept_count[d],
        "total_salary": dept_total[d],
        "avg_salary": round(dept_total[d] / dept_count[d], 2),
    })
with open("dept_summary.json", "w", encoding="utf-8") as f:
    json.dump(summary, f, indent=2)
with open("dept_summary.json", encoding="utf-8") as f:
    back = json.load(f)
print(len(back))                           # 5
print(back[0]["department"])               # Engineering
print(back[1]["avg_salary"])               # 55800.0

# Q33
with open("employees.json", "w", encoding="utf-8") as f:
    json.dump(employees, f, indent=2)
with open("employees.json", encoding="utf-8") as f:
    text = f.read()
print(text.count('"city": null'))          # 2

# Q34
with open("departments.csv", "w", newline="", encoding="utf-8") as f:
    writer = csv.DictWriter(f, fieldnames=["name", "budget", "location"])
    writer.writeheader()
    writer.writerows(departments)
with open("departments.csv", encoding="utf-8") as f:
    print(len(f.readlines()))              # 7

# Q35
print(sum(len(cities) for cities in company["offices"].values()))   # 4
