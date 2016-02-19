From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Evince: Add XPS file support
Date: Fri, 19 Feb 2016 19:21:46 +0000
Message-ID: <13133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13133
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds optional XPS (XML Paper Specification) file support to `evince`. It fixes `libgxps` in the passing, which did not propagate `libarchive` (but which is needed in order to use `libgxps`).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13133
base-commit: 5ed9176c52e4ceed2755a19b3e8357a0772de8ff
