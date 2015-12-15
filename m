From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Simplified totalmem calculation for zram.nix
Date: Tue, 15 Dec 2015 16:19:37 +0000
Message-ID: <11737.c164815424@nixpkgs.nixlore.dev>
In-Reply-To: <11737@nixpkgs.nixlore.dev>
References: <11737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11737#issuecomment-164815424
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CMCDragonkai First result when searching in Google: http://procps.sourceforge.net/

Quoting:

`procps is the package that has a bunch of small useful utilities that give information about processes using the /proc filesystem. The package includes the programs ps, top, vmstat, w, kill, free, slabtop, and skill.`

In `all-packages.nix` you can find the `procps`, `procps-old`, `procps-ng` attributes (they point to different `procps` packages). You can find the derivations themselves in `pkgs/os-specific/linux/`, directories `procps` and `procps-ng`.
