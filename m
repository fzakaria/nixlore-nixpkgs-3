From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: exfat is marked as broken
Date: Mon, 14 Jan 2019 19:48:11 +0000
Message-ID: <53678.c454137338@nixpkgs.nixlore.dev>
In-Reply-To: <53678@nixpkgs.nixlore.dev>
References: <53678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53678#issuecomment-454137338
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should this have hit by now?

```
> nix-channel --list
home-manager https://github.com/rycee/home-manager/archive/master.tar.gz
nixos https://nixos.org/channels/nixos-unstable
> nixos-rebuild boot
building Nix...
building the system configuration...
error: Package ‘exfat-nofuse-2018-04-16-4.19.13’ in /nix/var/nix/profiles/per-user/root/channels/nixos/pkgs/os-specific/linux/exfat/default.nix:31 is marked as broken, refusing to evaluate.
```
