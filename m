From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rabbitmq-server: 3.6.10 -> 3.6.15 (and various improvements)
Date: Mon, 19 Feb 2018 18:35:58 +0000
Message-ID: <35194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35194
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- split outputs (doc, man, out)
- a new runtime dependency on getconf
- fix up SCRIPTS_DIR in wrapper
- clean output folder of stray doc files
- add license & maintainer

Tested with `nixos/tests/rabbitmq.nix`, inside a docker image and manually.

cc @binarin @phunehehe @nlewo @datakurre

---
GitHub: https://github.com/NixOS/nixpkgs/pull/35194
base-commit: e2cb1180aad7414945dfe1b89c873db02e072683
