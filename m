From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Cjdns
Date: Tue, 15 Apr 2014 02:06:32 +0000
Message-ID: <2265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2265
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes some cjdns build failures.

The problem was the build system is pile of garbage and wasn't building a bundled copy of libuv at the right time. I've patched it to use libuv as built by nix instead.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2265
base-commit: ba2f861f055a46b48eb001190f67c383fed7e220
