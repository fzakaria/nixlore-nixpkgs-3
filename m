From: "sjmackenzie" <sjmackenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Problem: erlang in nixpkgs doesn't support jinterface + no hipe
Date: Thu, 29 Jan 2015 08:38:09 +0000
Message-ID: <6044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6044
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Solution:
- Every Erlang programmer expects Hipe to be enabled; So it's now enabled by default
- Java support is very often needed, many expect it by default. So I've added top-level support for erlang-javac and erlang-javac-odbc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6044
base-commit: db75b5d052f67ffdda7232ab032161343e8cca59
