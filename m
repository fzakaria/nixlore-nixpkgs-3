From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome-settings-daemon is not on the PATH
Date: Tue, 10 Jan 2017 17:11:11 +0000
Message-ID: <21782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21782
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I would like to use `gnome-setings-daemon` under i3. I have the full gnome environment installed, but when I run `gnome-settings-daemon`, I get a `command not found` error. Why is this binary not on the PATH? In other distributions it is on the non-standard path `/usr/libexec/gnome-settings-daemon`, might this have something to do with it?

### Steps to reproduce
Install `gnome-settings-daemon` and try running it from a terminal. 

## Technical details

* System: 17.03pre98383.7ee897a (Gorilla)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21782
