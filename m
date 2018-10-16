From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] speedtest-cli: move to pythonPackages, add to home-assistant
Date: Tue, 16 Oct 2018 22:58:41 +0000
Message-ID: <48596.c430430250@nixpkgs.nixlore.dev>
In-Reply-To: <48596@nixpkgs.nixlore.dev>
References: <48596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48596#issuecomment-430430250
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48596&attempt_id=e3ac9499-8e30-41c4-bdae-56c8effd1fe2)

Attempted: python3Packages.speedtest-cli

Partial log (click to expand)
```
/build/speedtest-cli-2.0.2
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7yrapp93w2am0h3x18h932pb8lwndy2z-python3.6-speedtest-cli-2.0.2
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7yrapp93w2am0h3x18h932pb8lwndy2z-python3.6-speedtest-cli-2.0.2/lib  /nix/store/7yrapp93w2am0h3x18h932pb8lwndy2z-python3.6-speedtest-cli-2.0.2/bin
patching script interpreter paths in /nix/store/7yrapp93w2am0h3x18h932pb8lwndy2z-python3.6-speedtest-cli-2.0.2
checking for references to /build in /nix/store/7yrapp93w2am0h3x18h932pb8lwndy2z-python3.6-speedtest-cli-2.0.2...
wrapping `/nix/store/7yrapp93w2am0h3x18h932pb8lwndy2z-python3.6-speedtest-cli-2.0.2/bin/speedtest-cli'...
wrapping `/nix/store/7yrapp93w2am0h3x18h932pb8lwndy2z-python3.6-speedtest-cli-2.0.2/bin/speedtest'...
/nix/store/7yrapp93w2am0h3x18h932pb8lwndy2z-python3.6-speedtest-cli-2.0.2
```
