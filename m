From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbsd: 0.8.7 -> 0.9.1
Date: Wed, 23 May 2018 07:01:46 +0000
Message-ID: <40969.c391241997@nixpkgs.nixlore.dev>
In-Reply-To: <40969@nixpkgs.nixlore.dev>
References: <40969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40969#issuecomment-391241997
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40969&attempt_id=4b1b6f15-c60b-43f1-aae6-e885dd74b63c)

Attempted: libbsd

Partial log (click to expand)
```
make[1]: Leaving directory '/build/libbsd-0.9.1'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lvkm6cz69vsvk6099j5crq3xjan33a84-libbsd-0.9.1
shrinking /nix/store/lvkm6cz69vsvk6099j5crq3xjan33a84-libbsd-0.9.1/lib/libbsd.so.0.9.1
gzipping man pages under /nix/store/lvkm6cz69vsvk6099j5crq3xjan33a84-libbsd-0.9.1/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lvkm6cz69vsvk6099j5crq3xjan33a84-libbsd-0.9.1/lib
patching script interpreter paths in /nix/store/lvkm6cz69vsvk6099j5crq3xjan33a84-libbsd-0.9.1
checking for references to /build in /nix/store/lvkm6cz69vsvk6099j5crq3xjan33a84-libbsd-0.9.1...
/nix/store/lvkm6cz69vsvk6099j5crq3xjan33a84-libbsd-0.9.1
```
