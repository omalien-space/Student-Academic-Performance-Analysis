import pandas as pd
import matplotlib.pyplot as plt
import seaborn as sns

df = pd.read_csv("../Students_Analysis.csv")

print(df.head())
print(df.shape)
print(df.columns)
print(df.isnull().sum())
print("Duplicate rows:", df.duplicated().sum())
print("Duplicate Student IDs:", df["Student_ID"].duplicated().sum())
print("Average Final Exam Marks:", df["Final_Exam_Marks"].mean())
department_avg = df.groupby("Department")["Final_Exam_Marks"].mean()

print("\nDepartment-wise Average Marks:")
print(department_avg)
result_count = df["Result"].value_counts()

print("\nPass and Fail Distribution:")
print(result_count)
pass_percentage = (566 / 750) * 100

print("\nOverall Pass Percentage:", round(pass_percentage, 2), "%")
pass_percentage = (df["Result"].value_counts().get("Pass", 0) / len(df)) * 100

print("\nOverall Pass Percentage:", round(pass_percentage, 2), "%")
category_count = df["Performance_Category"].value_counts()

print("\nStudent Performance Categories:")
print(category_count)
category_count = df["Performance_Category"].value_counts()

category_count.plot(kind="bar")

plt.title("Student Performance Categories")
plt.xlabel("Performance Category")
plt.ylabel("Number of Students")
plt.savefig("performance_categories.png", dpi=300, bbox_inches="tight")

plt.show()

department_avg.plot(kind="bar")

plt.title("Average Final Exam Marks by Department")
plt.xlabel("Department")
plt.ylabel("Average Final Exam Marks")
plt.savefig("department_average_marks.png", dpi=300, bbox_inches="tight")

plt.show()
result_count.plot(kind="bar")

plt.title("Pass and Fail Distribution")
plt.xlabel("Result")
plt.ylabel("Number of Students")
plt.savefig("pass_fail_distribution.png", dpi=300, bbox_inches="tight")

plt.show()
plt.scatter(df["Attendance_Percentage"], df["Final_Exam_Marks"])

plt.title("Attendance vs Final Exam Marks")
plt.xlabel("Attendance Percentage")
plt.ylabel("Final Exam Marks")
plt.savefig("attendance_vs_final_marks.png", dpi=300, bbox_inches="tight")

plt.show()
correlation = df[[
    "Attendance_Percentage",
    "Study_Hours_Per_Day",
    "Assignment_Score",
    "Internal_Marks",
    "Previous_Semester_Marks",
    "Final_Exam_Marks"
]].corr()

print("\nCorrelation Analysis:")
print(correlation)

plt.figure(figsize=(10, 6))

sns.heatmap(correlation, annot=True, cmap="coolwarm", fmt=".2f")

plt.title("Student Academic Performance Correlation Heatmap")

plt.savefig("correlation_heatmap.png", dpi=300, bbox_inches="tight")

plt.show()


# 1. Top 10 Performing Students
top_10 = df.nlargest(10, "Final_Exam_Marks")

print("\nTOP 10 PERFORMING STUDENTS:")
print(top_10[["Student_ID", "Student_Name", "Department", "Final_Exam_Marks"]])


# 2. Bottom 10 Performing Students
bottom_10 = df.nsmallest(10, "Final_Exam_Marks")

print("\nBOTTOM 10 PERFORMING STUDENTS:")
print(bottom_10[["Student_ID", "Student_Name", "Department", "Final_Exam_Marks"]])


# 3. Department-wise Pass Percentage
department_results = df.groupby("Department").agg(
    Total_Students=("Student_ID", "count"),
    Passed_Students=("Result", lambda x: (x == "Pass").sum())
)

department_results["Pass_Percentage"] = (
    department_results["Passed_Students"] /
    department_results["Total_Students"] * 100
)

print("\nDEPARTMENT-WISE PASS PERCENTAGE:")
print(department_results.round(2))


# 4. Attendance Analysis
low_attendance = df[df["Attendance_Percentage"] < 75]

print("\nSTUDENTS WITH ATTENDANCE BELOW 75%:")
print("Number of Students:", len(low_attendance))
print("Percentage:", round(len(low_attendance) / len(df) * 100, 2), "%")


# Save analysis results
top_10.to_csv("top_10_students.csv", index=False)
bottom_10.to_csv("bottom_10_students.csv", index=False)
department_results.to_csv("department_pass_percentage.csv")

print("\nAll additional analysis files saved successfully!")
