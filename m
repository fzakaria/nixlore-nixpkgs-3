From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: binutils is huge
Date: Sun, 12 Aug 2018 12:17:13 +0000
Message-ID: <44936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44936
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit de28bd4832 grew `binutils.out` from 26 to 206 MiB, and as a result `stdenv` closure grew considerably.  The commit (and issue) is several months old, so both master and 18.03 are affected.

@Ericson2314: that was an accident and not a known trade-off, right?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44936
