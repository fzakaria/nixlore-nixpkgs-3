From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] afl: Fix afl-qemu build by applying patches for glibc-2.30
Date: Fri, 13 Mar 2020 08:54:17 +0000
Message-ID: <82470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82470
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of #82432 (let's get that one merged first before considering this one).

I've built this with `nix build -f ~/nixpkgs afl` to ensure it builds on release-20.03 as well.

`nix-build ~/nixpkgs -A afl` also works (gives more visible output).

ZHF: #80379

---
GitHub: https://github.com/NixOS/nixpkgs/pull/82470
base-commit: 8e7396eef8ab0308d49586af1bb8e0352efedb2d
