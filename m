From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnustep-base: remove unused libgcrypt
Date: Thu, 17 Dec 2026 21:20:31 +0000
Message-ID: <603843.c7821327515@nixpkgs.nixlore.dev>
In-Reply-To: <603843@nixpkgs.nixlore.dev>
References: <603843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603843#issuecomment-7821327515
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 603843`
Commit: [`9c06eea49a5237cc08baddbc7a9a76b62b257375`](https://github.com/NixOS/nixpkgs/commit/9c06eea49a5237cc08baddbc7a9a76b62b257375) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9c06eea49a5237cc08baddbc7a9a76b62b257375..pull/603843/head))
Merge: [`4faf7ac6e3bb8016716d64dd56a70df216234a4f`](https://github.com/NixOS/nixpkgs/commit/4faf7ac6e3bb8016716d64dd56a70df216234a4f)

Triggered by @Letgamer (62446107)
Logs: https://github.com/Letgamer/nixpkgs-review-gha/actions/runs/50110822879/attempts/1

---
### `x86_64-linux`
:x: 8 packages failed to build:

- datalad
- datalad-gooey
- portmod
- python314Packages.datalad
- python314Packages.datalad-core
- python314Packages.datalad-gooey
- python314Packages.datalad-next
- python314Packages.heudiconv
:white_check_mark: 42 packages built:

- bazarr
- bookworm
- crosspatch
- bottles-unwrapped
- fastflix
- gnustep-back
- gnustep-base
- gnustep-gui
- gnustep-systempreferences
- gogUnpackHook
- gorm
- gworkspace
- innoextract
- irori-unwrapped
- irori
- minigalaxy
- openrct2
- openvpn-auth-ldap
- owl-compositor
- patool (python314Packages.patool)
- pikopixel
- projectcenter
- iscc
- bottles
- python313Packages.datalad
- python313Packages.datalad-core
- python313Packages.datalad-next
- python313Packages.patool
- python313Packages.pyunpack
- python313Packages.reusables
- python314Packages.pyunpack
- python314Packages.reusables
- sogo
- sope
- unar
- python313Packages.heudiconv
- unrar-wrapper
- vcmi
- python313Packages.datalad-gooey
- xarchiver
- unblob
- wargus

---
### `aarch64-linux`
:x: 1 package failed to build:

- portmod
:white_check_mark: 45 packages built:

- bazarr
- crosspatch
- bookworm
- fastflix
- gnustep-back
- gnustep-base
- gnustep-gui
- gnustep-systempreferences
- gogUnpackHook
- gorm
- gworkspace
- innoextract
- datalad
- iscc
- openrct2
- openvpn-auth-ldap
- owl-compositor
- patool (python314Packages.patool)
- pikopixel
- datalad-gooey
- projectcenter
- irori-unwrapped
- python313Packages.datalad
- python313Packages.datalad-core
- python313Packages.datalad-next
- python313Packages.patool
- python313Packages.pyunpack
- python313Packages.reusables
- python314Packages.datalad
- python314Packages.datalad-core
- python314Packages.datalad-gooey
- python314Packages.datalad-next
- python313Packages.datalad-gooey
- python314Packages.pyunpack
- python314Packages.reusables
- sogo
- sope
- unar
- python314Packages.heudiconv
- unrar-wrapper
- python313Packages.heudiconv
- vcmi
- xarchiver
- unblob
- wargus

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
