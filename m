From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildRustCrate: support proc-macro in default prelude
Date: Mon, 13 Apr 2020 18:08:19 +0000
Message-ID: <85172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85172
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

With rust 1.42.0 "proc_macro" is supposed to be part of the standard prelude. For reasons that are beyond my understanding this language level change isn't part of the compiler but rather a change in cargo.

This PR updates our behavior to be compatible with what rust/cargo "proper" are doing.

cc @alyssais @nagisa

---
GitHub: https://github.com/NixOS/nixpkgs/pull/85172
base-commit: 79374b98700366f0aa39241c05a840c4c221c1c0
