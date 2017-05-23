From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] release-cross: Be less absurd in `ensureUnaffected` tests
Date: Tue, 23 May 2017 05:55:04 +0000
Message-ID: <26013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26013
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
We need to at least used a valid 4-part LLVM target "triple" and libc. Otherwise we'll get assertion errors during parsing.

###### Things done

- http://hydra.nixos.org/eval/1361430

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26013
base-commit: 8a423c3a90a4fdc92e6b44ec46c135d4ab13730e
