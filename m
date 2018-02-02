From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/installer-tools: Fix missing extraBuildFlags reference
Date: Fri, 02 Feb 2018 14:04:05 +0000
Message-ID: <34527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34527
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Installations that need special build options or includes did not evaluateduring calling nixos-install due to a missing reference to the extraBuildFlags variable.

###### Motivation for this change

- Be able to use the installer to install arbitrary system configurations that are based on non-`<nixpkgs>` channels.

###### Things done

- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/34527
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
