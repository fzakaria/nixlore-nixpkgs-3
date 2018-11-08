From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL2_mixer: 2.0.2 -> 2.0.4
Date: Thu, 08 Nov 2018 21:55:58 +0000
Message-ID: <49948.c437170280@nixpkgs.nixlore.dev>
In-Reply-To: <49948@nixpkgs.nixlore.dev>
References: <49948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49948#issuecomment-437170280
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49948&attempt_id=1f07caed-db37-4f26-a622-bb0093421f0d)

Attempted: SDL2_mixer

Partial log (click to expand)
```
more information, such as the ld(1) and ld.so(8) manual pages.
----------------------------------------------------------------------
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/k8ddxq17slax40wkh0cajak77xh2adf2-SDL2_mixer-2.0.4
shrinking /nix/store/k8ddxq17slax40wkh0cajak77xh2adf2-SDL2_mixer-2.0.4/lib/libSDL2_mixer-2.0.so.0.2.2
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k8ddxq17slax40wkh0cajak77xh2adf2-SDL2_mixer-2.0.4/lib
patching script interpreter paths in /nix/store/k8ddxq17slax40wkh0cajak77xh2adf2-SDL2_mixer-2.0.4
checking for references to /build in /nix/store/k8ddxq17slax40wkh0cajak77xh2adf2-SDL2_mixer-2.0.4...
/nix/store/k8ddxq17slax40wkh0cajak77xh2adf2-SDL2_mixer-2.0.4
```
