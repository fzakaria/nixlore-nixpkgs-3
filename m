From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goxel: 0.7.3 -> 0.8.0
Date: Mon, 30 Apr 2018 23:33:15 +0000
Message-ID: <39768.c385559225@nixpkgs.nixlore.dev>
In-Reply-To: <39768@nixpkgs.nixlore.dev>
References: <39768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39768#issuecomment-385559225
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39768&attempt_id=eb2bee8c-e47a-4ff7-bdb5-3c2e0553e8c5)

Attempted: goxel

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/1l4k91l7aby8gy59nrcf9dmfc1jy890l-goxel-0.8.0/bin/goxel
shrinking RPATHs of ELF executables and libraries in /nix/store/1l4k91l7aby8gy59nrcf9dmfc1jy890l-goxel-0.8.0
shrinking /nix/store/1l4k91l7aby8gy59nrcf9dmfc1jy890l-goxel-0.8.0/bin/.goxel-wrapped
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1l4k91l7aby8gy59nrcf9dmfc1jy890l-goxel-0.8.0/bin
patching script interpreter paths in /nix/store/1l4k91l7aby8gy59nrcf9dmfc1jy890l-goxel-0.8.0
checking for references to /build in /nix/store/1l4k91l7aby8gy59nrcf9dmfc1jy890l-goxel-0.8.0...
/nix/store/1l4k91l7aby8gy59nrcf9dmfc1jy890l-goxel-0.8.0
```
