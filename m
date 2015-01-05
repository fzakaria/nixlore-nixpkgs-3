From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Add libkeyfinder and keyfinder{,-cli} interfaces
Date: Mon, 05 Jan 2015 07:58:32 +0000
Message-ID: <5587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5587
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A very useful library, CLI tool, and Qt 5 GUI to automatically detect the key of _most_ audio files.

The `{lib,}keyfinder` packages are both MacOS X projects that also build and run fine on Linux (with a few hiccups left in the GUI). However, `.platforms` is currently limited to Linux because I have never owned a Mac in my life. Help welcome.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5587
base-commit: 45a34f65fe143f0e68e74719165d3935ba5731d4
