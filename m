From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] postgresql: add version 10.0
Date: Fri, 06 Oct 2017 22:07:25 +0000
Message-ID: <30170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30170
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See: https://www.postgresql.org/docs/current/static/release-10.html

The test succeeds: `nix-build nixos/release.nix -A tests.postgresql.postgresql100`

It feels a bit weird calling the attribute `postgresql100` but it's consistent with the other attributes like `postgresql96`. It might be better calling it `postgresql10_0` but then we should rename (or add aliases for) the other attributes like `postgresql9_6`. Of course we can always do this later...

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30170
base-commit: 005210dfb3737954463022ed6dd08d1b812f98fa
