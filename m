From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib: Move fixed-point combinators out of trivial
Date: Mon, 29 May 2017 22:16:37 +0000
Message-ID: <26219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26219
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Trivia != prelude. This is a better organized and less likely to scare off new contributors.

###### Things done

No hashes should be changed, grepped for `fix` and `trivia` to roughly check potential for newly-unbound identifiers.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26219
base-commit: 4e88e82e065653f0ca3418aaa7b2af7cdcde8e15
