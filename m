From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] darwin stdenv: Float `persistentN` bindings into per-stage `let`s
Date: Wed, 16 Aug 2017 20:40:15 +0000
Message-ID: <28322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28322
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is a first step to formatting like the bootstrapping for other platforms.

Talked about on IRC, and @LnL7 and @copumpkin thought this was a good idea---but let's have one of you confirm before I merge.

###### Things done

The hash of the darwin stdenv is the same.

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28322
base-commit: cb2f2aa563a5be0eca70d3a16a9351a7d419438f
