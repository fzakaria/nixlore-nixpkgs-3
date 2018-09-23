From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] treewide: mass rebuild noop cleanups
Date: Sun, 23 Sep 2018 17:27:39 +0000
Message-ID: <47233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47233
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

First patch is the first patch of #46115 (which should also close #43547 again, but without the "controversial" second patch of #46115), second patch is a fixed edited version of #46127, the rest are trivial noop changes that cause mass rebuilds.

###### Things done

- [X] Trivial.
- [X] All touched packages still build.
- [X] Running on top of this for a month without issues.

/cc @Ericson2314

---
GitHub: https://github.com/NixOS/nixpkgs/pull/47233
base-commit: 0ae8ac86510aae6491f49964f0b8af99dc2869e9
