From: "AMDphreak" <AMDphreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild: Ask for admin privileges
Date: Fri, 15 Feb 2019 07:05:12 +0000
Message-ID: <55802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55802
X-GitHub-Login: AMDphreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`nixos-rebuild` should ask for elevated privileges.

citing this: **VSCode does not build (declarative installation)** #55790

> Additionally, it appears that you've used `nixos-rebuild` without `sudo` which is probably why you got the permission error.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55802
