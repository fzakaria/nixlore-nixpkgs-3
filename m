From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] graphene-hardened-malloc: 190405.003.2019.04.01.19 -> 1
Date: Thu, 18 Jul 2019 12:27:49 +0000
Message-ID: <65021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65021
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The initial stable standalone release.

The integer numbered tags are the standalone releases, while the
PQ3B.190705.003.2019.07.01.21 style tags are part of GrapheneOS releases.

For us it probably makes the most sense to track the standalone releases.

Note that the install check phase currently fails, so this is WIP. It's a little unclear to me that the install check phase is all that useful, does it really uncover problems in the packaging or upstream bugs? It seems to me primarily the latter. @risicle thoughts on this?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/65021
base-commit: 59b08e6759c94cc1f4a1ff14a0aff24742d6cd62
