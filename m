From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] networkmanager: 1.12.2 -> 1.14.4
Date: Wed, 28 Nov 2018 08:33:32 +0000
Message-ID: <51122.c442362674@nixpkgs.nixlore.dev>
In-Reply-To: <51122@nixpkgs.nixlore.dev>
References: <51122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51122#issuecomment-442362674
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51122&attempt_id=87f410fd-9df8-4b8f-ba11-2e4f7cb79e93)

Attempted: networkmanager

Partial log (click to expand)
```
setting SOURCE_DATE_EPOCH to timestamp 1540369249 of file NetworkManager-1.14.4/src/settings/plugins/ifcfg-rh/tests/network-scripts/ifcfg-aliasem3:1
patching sources
applying patch /nix/store/kas9wik0c24cypwvdc2cmr1r9i67hkf9-attachment.cgi?id=372953
patching file clients/common/nm-vpn-helpers.c
applying patch /nix/store/a3vqyf8k23vq06k38lrw9v220zq50xrf-0a3755c1799d3a4dc1875d4c59c7c568a64c8456.patch
patching file libnm-core/nm-version.h
Hunk #1 FAILED at 161.
1 out of 1 hunk FAILED -- saving rejects to file libnm-core/nm-version.h.rej
builder for '/nix/store/igq55rhpmflja0gkhriy8rbqnmkndf02-network-manager-1.14.4.drv' failed with exit code 1
error: build of '/nix/store/igq55rhpmflja0gkhriy8rbqnmkndf02-network-manager-1.14.4.drv' failed
```
