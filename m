From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] [20.03] Remove trv
Date: Fri, 28 Feb 2020 20:37:14 +0000
Message-ID: <81321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81321
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of #80654 to 20.03

This removes a few legacy packages that are broken on linux with glibc ≥ 2.28.

ZHF: #80379 

Ping @NixOS/nixos-release-managers

---
GitHub: https://github.com/NixOS/nixpkgs/pull/81321
base-commit: 60855a7c19d6eadfb5e7dc76c37a8506a1510f76
