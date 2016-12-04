From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib/generators: add toKeyValue & mkKeyValueLine
Date: Sun, 04 Dec 2016 19:56:01 +0000
Message-ID: <20903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20903
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

generators for the common use case of simple config files which hold keys and
values. Used in the implementation for toINI.

- [x] three new unit tests that pass, old tests pass as well

Can be used in https://github.com/NixOS/nixpkgs/pull/20888 directly.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20903
base-commit: ae0bfae8102196fed738a0140ae14f3a41f836f3
