From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lib/types: Add oneOf, extension of either to a list of types
Date: Thu, 01 Aug 2019 14:01:33 +0000
Message-ID: <65728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65728
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Oftentimes a type such as `either str (either bool (either int float))` is needed, which is annoying to write. This change allows you to use `oneOf [ str bool int float ]` instead. This will be useful for the implementation of NixOS/rfcs#42

Ping @Profpatsch @rycee @danbst 

###### Things done

- [x] Added tests and ran them successfully
- [x] Added documentation and built it successfully

---
GitHub: https://github.com/NixOS/nixpkgs/pull/65728
base-commit: 06996d382e2175429ee895bfd83675d3d4517991
