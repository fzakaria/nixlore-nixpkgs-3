From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmbim: 1.16.0 -> 1.16.2
Date: Fri, 17 Aug 2018 07:12:39 +0000
Message-ID: <45201.c413778784@nixpkgs.nixlore.dev>
In-Reply-To: <45201@nixpkgs.nixlore.dev>
References: <45201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45201#issuecomment-413778784
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45201&attempt_id=bbacc17a-ae47-44a8-a1bc-07a0849a7d7e)

Attempted: libmbim

Partial log (click to expand)
```
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z9nflq009ibz5j8mg30lllv7iry42rrf-libmbim-1.16.2-dev/lib
patching script interpreter paths in /nix/store/z9nflq009ibz5j8mg30lllv7iry42rrf-libmbim-1.16.2-dev
checking for references to /build in /nix/store/z9nflq009ibz5j8mg30lllv7iry42rrf-libmbim-1.16.2-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/ga0ivvf33dk8rcqhhm8h83lys1w3131x-libmbim-1.16.2-man
gzipping man pages under /nix/store/ga0ivvf33dk8rcqhhm8h83lys1w3131x-libmbim-1.16.2-man/share/man/
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/ga0ivvf33dk8rcqhhm8h83lys1w3131x-libmbim-1.16.2-man
checking for references to /build in /nix/store/ga0ivvf33dk8rcqhhm8h83lys1w3131x-libmbim-1.16.2-man...
/nix/store/6xkasfs7aykpk05z17szqfq087kkgk3p-libmbim-1.16.2
```
