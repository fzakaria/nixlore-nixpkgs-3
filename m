From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] speedtest-cli: move to pythonPackages, add to home-assistant
Date: Wed, 17 Oct 2018 15:11:34 +0000
Message-ID: <48596.c430668447@nixpkgs.nixlore.dev>
In-Reply-To: <48596@nixpkgs.nixlore.dev>
References: <48596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48596#issuecomment-430668447
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48596&attempt_id=70dea44f-a848-41f9-9e8b-b0936cd7b354)

Attempted: home-assistant, speedtest-cli

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7yrapp93w2am0h3x18h932pb8lwndy2z-python3.6-speedtest-cli-2.0.2
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7yrapp93w2am0h3x18h932pb8lwndy2z-python3.6-speedtest-cli-2.0.2/lib  /nix/store/7yrapp93w2am0h3x18h932pb8lwndy2z-python3.6-speedtest-cli-2.0.2/bin
patching script interpreter paths in /nix/store/7yrapp93w2am0h3x18h932pb8lwndy2z-python3.6-speedtest-cli-2.0.2
checking for references to /build in /nix/store/7yrapp93w2am0h3x18h932pb8lwndy2z-python3.6-speedtest-cli-2.0.2...
wrapping `/nix/store/7yrapp93w2am0h3x18h932pb8lwndy2z-python3.6-speedtest-cli-2.0.2/bin/speedtest-cli'...
wrapping `/nix/store/7yrapp93w2am0h3x18h932pb8lwndy2z-python3.6-speedtest-cli-2.0.2/bin/speedtest'...
/nix/store/xrj6ql19hmf3jpp0mq9w63rfw5rkcj11-homeassistant-0.77.3
/nix/store/7yrapp93w2am0h3x18h932pb8lwndy2z-python3.6-speedtest-cli-2.0.2
```
