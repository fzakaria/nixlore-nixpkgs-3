From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgit2_0_27: 0.27.3 -> 0.27.4
Date: Fri, 17 Aug 2018 07:10:30 +0000
Message-ID: <45200.c413778383@nixpkgs.nixlore.dev>
In-Reply-To: <45200@nixpkgs.nixlore.dev>
References: <45200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45200#issuecomment-413778383
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45200&attempt_id=437ad175-b47a-4bcd-b715-ab54c8a623c2)

Attempted: libgit2_0_27

Partial log (click to expand)
```
-- Installing: /nix/store/7cgqmvy5sa1a9y77dliprq33z62q28k1-libgit2-0.27.4/include/git2/annotated_commit.h
-- Installing: /nix/store/7cgqmvy5sa1a9y77dliprq33z62q28k1-libgit2-0.27.4/include/git2.h
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7cgqmvy5sa1a9y77dliprq33z62q28k1-libgit2-0.27.4
shrinking /nix/store/7cgqmvy5sa1a9y77dliprq33z62q28k1-libgit2-0.27.4/lib/libgit2.so.0.27.4
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7cgqmvy5sa1a9y77dliprq33z62q28k1-libgit2-0.27.4/lib
patching script interpreter paths in /nix/store/7cgqmvy5sa1a9y77dliprq33z62q28k1-libgit2-0.27.4
checking for references to /build in /nix/store/7cgqmvy5sa1a9y77dliprq33z62q28k1-libgit2-0.27.4...
/nix/store/7cgqmvy5sa1a9y77dliprq33z62q28k1-libgit2-0.27.4
```
