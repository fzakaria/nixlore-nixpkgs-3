From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `fetchGit` requires `git` as runtime dependency
Date: Thu, 13 Sep 2018 13:08:25 +0000
Message-ID: <46603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46603
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

nixos/nix#2419

nix already requires git to build, but it fails to evaluate anything fetchGit without git installed. Maybe git should be a runtime dependency?




### Steps to reproduce

Install nix but not git, use `fetchGit`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46603
