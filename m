From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flow: 0.64.0 -> 0.65.0
Date: Thu, 08 Feb 2018 01:07:54 +0000
Message-ID: <34718.c363968005@nixpkgs.nixlore.dev>
In-Reply-To: <34718@nixpkgs.nixlore.dev>
References: <34718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34718#issuecomment-363968005
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34718&attempt_id=9b0ef71f-52f7-4e7b-9cec-4ddeb2621516)

Partial log (click to expand)
```
cp _build/src/flow.native bin/flow
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6pfxkg2x1d1kdvn28y2x3kvzmyzc1sxl-flow-0.65.0
shrinking /nix/store/6pfxkg2x1d1kdvn28y2x3kvzmyzc1sxl-flow-0.65.0/bin/flow
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/6pfxkg2x1d1kdvn28y2x3kvzmyzc1sxl-flow-0.65.0/bin 
patching script interpreter paths in /nix/store/6pfxkg2x1d1kdvn28y2x3kvzmyzc1sxl-flow-0.65.0
checking for references to /tmp/nix-build-flow-0.65.0.drv-0 in /nix/store/6pfxkg2x1d1kdvn28y2x3kvzmyzc1sxl-flow-0.65.0...
/nix/store/6pfxkg2x1d1kdvn28y2x3kvzmyzc1sxl-flow-0.65.0
```
