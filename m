From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [19.09] opensmtpd: apply patch for CVE-2020-7247.patch
Date: Wed, 29 Jan 2020 09:36:59 +0000
Message-ID: <78752.c579672447@nixpkgs.nixlore.dev>
In-Reply-To: <78752@nixpkgs.nixlore.dev>
References: <78752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78752#issuecomment-579672447
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those who don't want to wait for the channel to move forward:
```
export NIX_PATH='nixpkgs=https://github.com/NixOS/nixpkgs/archive/e4105b542a0c6828d24e99494ae8b434616429e6.tar.gz:nixos-config=/etc/nixos/configuration.nix'
nixos-rebuild switch/boot/...
```
