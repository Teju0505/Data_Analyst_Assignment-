total_minutes = int(input("Enter total minutes: "))

hours = total_minutes // 60
minutes = total_minutes % 60

result = ""

if hours > 0:
    if hours == 1:
        result += "1 hr"
    else:
        result += f"{hours} hrs"

if minutes > 0:
    if result:
        result += " "
    if minutes == 1:
        result += "1 minute"
    else:
        result += f"{minutes} minutes"

if total_minutes == 0:
    result = "0 minutes"

print(result)
