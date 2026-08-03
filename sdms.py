import mysql.connector


conn = mysql.connector.connect(
    host="localhost",
    user="root",
    password="23ka1a0530@92",
    database="Student_management"
)

cursor = conn.cursor()

print("Connected Successfully!")


def add_student():

    name = input("Enter Student Name : ")
    address = input("Enter Address : ")
    attendance = float(input("Enter Attendance : "))
    department = input("Enter Department : ")
    performance = input("Enter Performance : ")

    cursor.callproc(
        "AddStudent",
        (name, address, attendance, department, performance)
    )

    conn.commit()

    print("Student Added Successfully!")



def view_student():

    cursor.callproc("GetAllStudent")

    for result in cursor.stored_results():

        rows = result.fetchall()

        print("\n----------- STUDENT RECORDS -----------")

        for row in rows:
            print(row)


def update_student():

    sid = int(input("Enter Student ID : "))
    name = input("Enter New Name : ")
    address = input("Enter New Address : ")
    attendance = float(input("Enter Attendance : "))
    department = input("Enter Department : ")
    performance = input("Enter Performance : ")

    cursor.callproc(
        "UpdateStudent",
        (sid, name, address, attendance, department, performance)
    )

    conn.commit()

    print("Student Updated Successfully!")



def delete_student():

    sid = int(input("Enter Student ID : "))

    cursor.callproc(
        "DeleteStudent",
        (sid,)
    )

    conn.commit()

    print("Student Deleted Successfully!")



def search_student():

    name = input("Enter Student Name : ")

    cursor.callproc(
        "SearchStudent",
        (name,)
    )

    for result in cursor.stored_results():

        rows = result.fetchall()

        print("\n----------- SEARCH RESULT -----------")

        for row in rows:
            print(row)

while True:

    print("\n===============================")
    print(" STUDENT MANAGEMENT SYSTEM ")
    print("===============================")
    print("1. Add Student")
    print("2. View Student")
    print("3. Update Student")
    print("4. Delete Student")
    print("5. Search Student")
    print("6. Exit")

    choice = input("Enter Choice : ")

    if choice == "1":
        add_student()

    elif choice == "2":
        view_student()

    elif choice == "3":
        update_student()

    elif choice == "4":
        delete_student()

    elif choice == "5":
        search_student()

    elif choice == "6":
        break

    else:
        print("Invalid Choice!")

cursor.close()
conn.close()