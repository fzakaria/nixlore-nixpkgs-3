From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] Mingw fixes
Date: Sat, 21 Jul 2018 13:51:41 +0000
Message-ID: <43890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43890
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Some non-mass rebuild fixes for mingw.

- unmark a few packages as unix only
- fixes builds of:
  - file
  - openssl
  - ncurses
- add ```libgnurx``` (needed for file)
- add two wine tests to verify executables work

---
GitHub: https://github.com/NixOS/nixpkgs/pull/43890
base-commit: e975814b19ba8cb8052a60f18de2ee4aebe1190b
