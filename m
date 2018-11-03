From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightdm-mini-greeter: 0.3.3 -> 0.3.4
Date: Sat, 03 Nov 2018 16:20:07 +0000
Message-ID: <49655.c435600502@nixpkgs.nixlore.dev>
In-Reply-To: <49655@nixpkgs.nixlore.dev>
References: <49655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49655#issuecomment-435600502
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49655&attempt_id=cf55c25b-0601-4a62-8ea7-4279cb146bad)

Attempted: lightdm-mini-greeter

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hqf7jl9hzb9qwc5p39nngkm3zm7c4v42-lightdm-mini-greeter-0.3.4
shrinking /nix/store/hqf7jl9hzb9qwc5p39nngkm3zm7c4v42-lightdm-mini-greeter-0.3.4/bin/lightdm-mini-greeter
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hqf7jl9hzb9qwc5p39nngkm3zm7c4v42-lightdm-mini-greeter-0.3.4/bin
patching script interpreter paths in /nix/store/hqf7jl9hzb9qwc5p39nngkm3zm7c4v42-lightdm-mini-greeter-0.3.4
checking for references to /build in /nix/store/hqf7jl9hzb9qwc5p39nngkm3zm7c4v42-lightdm-mini-greeter-0.3.4...
/nix/store/hqf7jl9hzb9qwc5p39nngkm3zm7c4v42-lightdm-mini-greeter-0.3.4
```
