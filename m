From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] erlang: Add manpages to all release packages.
Date: Tue, 29 Jul 2014 01:03:46 +0000
Message-ID: <3396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3396
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For review by @the-kenny, as he's the maintainer of Erlang in `<nixpkgs>`.

This puts manpages into `$out/lib/erlang/man` and also symlinks them into `$out/share/man` with an `erl` suffix (similar to how Debian is handling this) so those manpages are unlikely to collide with any other manpages, like for example `inet(3)`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3396
base-commit: 62596693556e2080092864113aefe60b12376084
