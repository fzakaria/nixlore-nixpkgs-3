From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dash: 0.5.10.1 -> 0.5.10.2
Date: Mon, 21 May 2018 03:06:44 +0000
Message-ID: <40861.c390541306@nixpkgs.nixlore.dev>
In-Reply-To: <40861@nixpkgs.nixlore.dev>
References: <40861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40861#issuecomment-390541306
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40861&attempt_id=0c1caf2d-d965-481d-b52b-802f403d0628)

Attempted: dash

Partial log (click to expand)
```
make[1]: Leaving directory '/build/dash-0.5.10.2'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/h9yzq7zlgjpi3wr5aahwbffps2w5i1bw-dash-0.5.10.2
shrinking /nix/store/h9yzq7zlgjpi3wr5aahwbffps2w5i1bw-dash-0.5.10.2/bin/dash
gzipping man pages under /nix/store/h9yzq7zlgjpi3wr5aahwbffps2w5i1bw-dash-0.5.10.2/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h9yzq7zlgjpi3wr5aahwbffps2w5i1bw-dash-0.5.10.2/bin
patching script interpreter paths in /nix/store/h9yzq7zlgjpi3wr5aahwbffps2w5i1bw-dash-0.5.10.2
checking for references to /build in /nix/store/h9yzq7zlgjpi3wr5aahwbffps2w5i1bw-dash-0.5.10.2...
/nix/store/h9yzq7zlgjpi3wr5aahwbffps2w5i1bw-dash-0.5.10.2
```
