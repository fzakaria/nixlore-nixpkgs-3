From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.moviepy: 0.2.2.11 -> 0.2.3.5
Date: Fri, 09 Nov 2018 05:56:39 +0000
Message-ID: <49986.c437258681@nixpkgs.nixlore.dev>
In-Reply-To: <49986@nixpkgs.nixlore.dev>
References: <49986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49986#issuecomment-437258681
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49986&attempt_id=f4f464b8-f0de-4e6a-a24b-04d5c2251ce4)

Attempted: python36Packages.moviepy

Partial log (click to expand)
```
Requirement already satisfied: pillow in /nix/store/kaymr52l64afckrlprsfxnnhy1lj5bxd-python3.6-Pillow-5.2.0/lib/python3.6/site-packages (from imageio<3.0,>=2.1.2->moviepy==0.2.3.5) (5.2.0)
Installing collected packages: moviepy
Successfully installed moviepy-0.2.3.5
/build/moviepy-0.2.3.5
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nilaxns3bj6wpkcc6b1skv2h9vf2j2p5-python3.6-moviepy-0.2.3.5
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nilaxns3bj6wpkcc6b1skv2h9vf2j2p5-python3.6-moviepy-0.2.3.5/lib
patching script interpreter paths in /nix/store/nilaxns3bj6wpkcc6b1skv2h9vf2j2p5-python3.6-moviepy-0.2.3.5
checking for references to /build in /nix/store/nilaxns3bj6wpkcc6b1skv2h9vf2j2p5-python3.6-moviepy-0.2.3.5...
```
