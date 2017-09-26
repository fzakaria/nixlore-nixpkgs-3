From: "mkocha2" <mkocha2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PyCharm Python debugger CPython extension fails on NixOS
Date: Tue, 26 Sep 2017 13:02:19 +0000
Message-ID: <29807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29807
X-GitHub-Login: mkocha2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Python debugger extension does not work on NixOS.

![image](https://user-images.githubusercontent.com/30756411/30861475-1bbbcafc-a2cb-11e7-9f76-e9b526775563.png)

### Steps to reproduce
Create a break point, "Debug it" (such that it stops at the break point and displays the above window), and then click on Install, which results in:

![image](https://user-images.githubusercontent.com/30756411/30861562-629cc566-a2cb-11e7-99d1-166306ab42e1.png)

## Technical details

* System: 17.03.1858.3d04a557b7 (Gorilla)
* Nixpkgs version:  8a1fb4b504d644e8a97394be74a3d3a6298fcbe7

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29807
