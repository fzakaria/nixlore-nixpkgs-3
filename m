From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: generate-config.pl does not work well with boot.kernelPatches.extraConfig
Date: Mon, 01 Nov 2021 17:55:19 +0000
Message-ID: <59914.c956451959@nixpkgs.nixlore.dev>
In-Reply-To: <59914@nixpkgs.nixlore.dev>
References: <59914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59914#issuecomment-956451959
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> spews out tons of `Error in reading or end of file`

same with [linuxManualConfig](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/kernel/manual-config.nix)

https://github.com/NixOS/nixpkgs/blob/d917b8cdb3f692e604594d7732acd88eb684c3d1/pkgs/os-specific/linux/kernel/manual-config.nix#L161-L163

but i dont see how the interactive prompt is answered 0__o
when i run `make oldconfig` in a terminal, it blocks waiting for my input

> it keeps failing with `repeated question`

not here. [in my case](https://github.com/milahu/nur-packages/blob/master/pkgs/linux-firecracker/default.nix) the build continues
