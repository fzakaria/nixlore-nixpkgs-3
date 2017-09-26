From: "mkocha2" <mkocha2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Selecting python interpreter in PyCharm is slow
Date: Tue, 26 Sep 2017 12:07:11 +0000
Message-ID: <29803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29803
X-GitHub-Login: mkocha2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The dialog box in PyCharm to select a python interpreter is a DoS attack on my computer. Presumably because it tries to display a very large Nix store.

I had to wait around 20 minutes for the listing to complete using a HDD.

This problem doesn't exist on e.g. Debian/Ubuntu.

### Steps to reproduce
Open a new Python project and try to select an interpreter.

## Technical details

* System: 17.03.1858.3d04a557b7 (Gorilla)
* Nixpkgs version: 8a1fb4b504d644e8a97394be74a3d3a6298fcbe7

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29803
