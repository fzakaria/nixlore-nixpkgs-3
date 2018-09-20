From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eudev: 3.2.5 -> 3.2.6
Date: Thu, 20 Sep 2018 22:30:05 +0000
Message-ID: <47069.c423355108@nixpkgs.nixlore.dev>
In-Reply-To: <47069@nixpkgs.nixlore.dev>
References: <47069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47069#issuecomment-423355108
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47069&attempt_id=ab68c079-9953-40d4-bf79-48311f57a277)

Attempted: eudev

Partial log (click to expand)
```
shrinking /nix/store/f06v6qpdkxcqvkxabzlkrrzij41q4m8r-eudev-3.2.6/lib/udev/collect
shrinking /nix/store/f06v6qpdkxcqvkxabzlkrrzij41q4m8r-eudev-3.2.6/lib/udev/cdrom_id
shrinking /nix/store/f06v6qpdkxcqvkxabzlkrrzij41q4m8r-eudev-3.2.6/lib/udev/ata_id
shrinking /nix/store/f06v6qpdkxcqvkxabzlkrrzij41q4m8r-eudev-3.2.6/lib/libudev.so.1.6.3
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f06v6qpdkxcqvkxabzlkrrzij41q4m8r-eudev-3.2.6/lib  /nix/store/f06v6qpdkxcqvkxabzlkrrzij41q4m8r-eudev-3.2.6/bin  /nix/store/f06v6qpdkxcqvkxabzlkrrzij41q4m8r-eudev-3.2.6/sbin
patching script interpreter paths in /nix/store/f06v6qpdkxcqvkxabzlkrrzij41q4m8r-eudev-3.2.6
checking for references to /build in /nix/store/f06v6qpdkxcqvkxabzlkrrzij41q4m8r-eudev-3.2.6...
moving /nix/store/f06v6qpdkxcqvkxabzlkrrzij41q4m8r-eudev-3.2.6/sbin/* to /nix/store/f06v6qpdkxcqvkxabzlkrrzij41q4m8r-eudev-3.2.6/bin
/nix/store/f06v6qpdkxcqvkxabzlkrrzij41q4m8r-eudev-3.2.6
```
