From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin.iproute2mac: init at 1.2.1
Date: Sat, 09 Jun 2018 21:17:04 +0000
Message-ID: <41768.c395999510@nixpkgs.nixlore.dev>
In-Reply-To: <41768@nixpkgs.nixlore.dev>
References: <41768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41768#issuecomment-395999510
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41768&attempt_id=cd5874d1-099f-4ea5-b38c-03ec2844c59e)

Attempted: darwin.iproute2mac

Partial log (click to expand)
```
configuring
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/60jvgba0j6x9hq2q3m8q30c407v87jzd-iproute2mac-1.2.1/bin
patching script interpreter paths in /nix/store/60jvgba0j6x9hq2q3m8q30c407v87jzd-iproute2mac-1.2.1
/nix/store/60jvgba0j6x9hq2q3m8q30c407v87jzd-iproute2mac-1.2.1
```
