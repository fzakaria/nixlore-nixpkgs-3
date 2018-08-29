From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tests/mesos: fix test
Date: Wed, 29 Aug 2018 16:52:52 +0000
Message-ID: <45758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45758
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

fallout from 39e678e24e38f1f374eaf5463b424ebdf75df9af :
dockerTools.buildImage no longer applies default tag "latest"

###### Things done

- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/45758
base-commit: d6305a5bec497b9e4b3e8d40aa2e7a8446855465
