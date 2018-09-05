From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] stdenv: implement enableParallelChecking option
Date: Wed, 05 Sep 2018 01:21:11 +0000
Message-ID: <46079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46079
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Building and running tests with lots of cores, but fixing upstream `Makefile`s is hard.

#33599 ("Run check phase by default"). This is yet another^5 followup to #39464 ("stdenv: implement most of #33599").

###### Things done

- [X] Worked before rebase.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46079
base-commit: d93aa1c50fc8a83be1c709f905d8c94e1677845f
