From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babeld: 1.8.1 -> 1.8.2
Date: Thu, 17 May 2018 20:06:10 +0000
Message-ID: <40701.c389992772@nixpkgs.nixlore.dev>
In-Reply-To: <40701@nixpkgs.nixlore.dev>
References: <40701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40701#issuecomment-389992772
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40701&attempt_id=34852b61-7b40-4e49-972b-16cee1f05720)

Attempted: babeld

Partial log (click to expand)
```
cp -f babeld.man /nix/store/514iv6lbrgs6lff01qm68mqxy6258x6m-babeld-1.8.2/share/man/man8/babeld.8
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/514iv6lbrgs6lff01qm68mqxy6258x6m-babeld-1.8.2
shrinking /nix/store/514iv6lbrgs6lff01qm68mqxy6258x6m-babeld-1.8.2/bin/babeld
gzipping man pages under /nix/store/514iv6lbrgs6lff01qm68mqxy6258x6m-babeld-1.8.2/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/514iv6lbrgs6lff01qm68mqxy6258x6m-babeld-1.8.2/bin
patching script interpreter paths in /nix/store/514iv6lbrgs6lff01qm68mqxy6258x6m-babeld-1.8.2
checking for references to /build in /nix/store/514iv6lbrgs6lff01qm68mqxy6258x6m-babeld-1.8.2...
/nix/store/514iv6lbrgs6lff01qm68mqxy6258x6m-babeld-1.8.2
```
