From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinput: 1.12.2 -> 1.12.3
Date: Fri, 09 Nov 2018 20:46:25 +0000
Message-ID: <50056.c437490043@nixpkgs.nixlore.dev>
In-Reply-To: <50056@nixpkgs.nixlore.dev>
References: <50056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50056#issuecomment-437490043
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50056&attempt_id=b93596d7-2080-4c6b-b8c1-b0c56ef9447d)

Attempted: libinput

Partial log (click to expand)
```
strip is /nix/store/426i2d272x6c8j4shwl1377xj2cf1ijj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/375rpvxib82732vrz533v94fx1f5ya19-libinput-1.12.3/lib
patching script interpreter paths in /nix/store/375rpvxib82732vrz533v94fx1f5ya19-libinput-1.12.3
checking for references to /build in /nix/store/375rpvxib82732vrz533v94fx1f5ya19-libinput-1.12.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/hrqn7qb0sr07z0xqwsrmn6ain4zk7ifd-libinput-1.12.3-dev
strip is /nix/store/426i2d272x6c8j4shwl1377xj2cf1ijj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hrqn7qb0sr07z0xqwsrmn6ain4zk7ifd-libinput-1.12.3-dev/lib
patching script interpreter paths in /nix/store/hrqn7qb0sr07z0xqwsrmn6ain4zk7ifd-libinput-1.12.3-dev
checking for references to /build in /nix/store/hrqn7qb0sr07z0xqwsrmn6ain4zk7ifd-libinput-1.12.3-dev...
/nix/store/4wgp5xs2pb12iphxpc46zv89h8wsdwgh-libinput-1.12.3-bin
```
