From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] afl: 2.10b -> 2.23b
Date: Mon, 01 Aug 2016 20:52:55 +0000
Message-ID: <17436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17436
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like mostly performance enhancements and stability fixes.  The main user facing changes appear to be:
- The -Z option was removed
- A macro named FUZZING_BUILD_MODE_UNSAFE_FOR_PRODUCTION is defined when
  compiling with afl-gcc

Full changelog at http://lcamtuf.coredump.cx/afl/ChangeLog.txt

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17436
base-commit: 26a2392594ad432883f9af06951e7b4c5e108eac
