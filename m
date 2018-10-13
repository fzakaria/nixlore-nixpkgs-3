From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python pylama update
Date: Sat, 13 Oct 2018 08:19:15 +0000
Message-ID: <47895.c429521752@nixpkgs.nixlore.dev>
In-Reply-To: <47895@nixpkgs.nixlore.dev>
References: <47895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47895#issuecomment-429521752
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47895&attempt_id=c5754918-7fe8-4f17-b632-73b5ca641890)

Attempted: python3Packages.eradicate, python3Packages.pylama

Partial log (click to expand)
```
/build/pylama-7.5.5
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kdw99ikn61g1lv0widbkmjbkl5jl4vz2-python3.6-pylama-7.5.5
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kdw99ikn61g1lv0widbkmjbkl5jl4vz2-python3.6-pylama-7.5.5/lib  /nix/store/kdw99ikn61g1lv0widbkmjbkl5jl4vz2-python3.6-pylama-7.5.5/bin
patching script interpreter paths in /nix/store/kdw99ikn61g1lv0widbkmjbkl5jl4vz2-python3.6-pylama-7.5.5
checking for references to /build in /nix/store/kdw99ikn61g1lv0widbkmjbkl5jl4vz2-python3.6-pylama-7.5.5...
wrapping `/nix/store/kdw99ikn61g1lv0widbkmjbkl5jl4vz2-python3.6-pylama-7.5.5/bin/pylama'...
/nix/store/869lv9j4s2x4v09976s0a3ndqlk2ik4q-python3.6-eradicate-0.2.1
/nix/store/kdw99ikn61g1lv0widbkmjbkl5jl4vz2-python3.6-pylama-7.5.5
```
