From: "casey" <casey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ncurses: put tic binary in bin
Date: Sun, 13 Aug 2017 05:17:27 +0000
Message-ID: <28226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28226
X-GitHub-Login: casey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `tic` binary wasn't being exported from the ncurses package. `tic` is the terminfo compiler, needed if one wants to compile new entries for the terminfo datbase.

- [x] Tested using sandboxing
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux

Tested by compiling a new terminfo entry and confirming that it worked.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28226
base-commit: aa1e535b1be7ecba807244ce90f5a1d4b2c492cf
