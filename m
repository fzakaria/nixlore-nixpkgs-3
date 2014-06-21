From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fetchbzr, fetchdarcs, fetchhg: use `rev` attr
Date: Sat, 21 Jun 2014 18:24:15 +0000
Message-ID: <3038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3038
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it match the behaviour of fetchgit and fetchsvn, so it's
easier to write scripts that support all of them.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3038
base-commit: bf610b79ff00c0ab09b43dd2fd9a1a3aaa8af9b8
