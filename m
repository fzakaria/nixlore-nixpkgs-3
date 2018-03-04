From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] home-assistant: add multiple dependencies
Date: Sun, 04 Mar 2018 12:49:06 +0000
Message-ID: <36108.c370226729@nixpkgs.nixlore.dev>
In-Reply-To: <36108@nixpkgs.nixlore.dev>
References: <36108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36108#issuecomment-370226729
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36108&attempt_id=ecb8418a-df51-43ca-9c16-699a0ea24bd5)

Partial log (click to expand)
```
Installing collected packages: pytest-forked
Successfully installed pytest-forked-0.2
/build/pytest-forked-0.2
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/64dj92vpv8afb48xr5cf2m5qhbvj5dyv-python3.6-pytest-forked-0.2
strip is /nix/store/3l67pallq6xda4rgygnpaj8rhcqvzh6d-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/64dj92vpv8afb48xr5cf2m5qhbvj5dyv-python3.6-pytest-forked-0.2/lib
patching script interpreter paths in /nix/store/64dj92vpv8afb48xr5cf2m5qhbvj5dyv-python3.6-pytest-forked-0.2
checking for references to /build in /nix/store/64dj92vpv8afb48xr5cf2m5qhbvj5dyv-python3.6-pytest-forked-0.2...
/nix/store/rvjmvknsfp5x6dx137djk0f3yrf0ja6j-appdaemon-3.0.0b3
```
