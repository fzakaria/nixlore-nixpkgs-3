From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.libxshmfence: 1.2 -> 1.3
Date: Tue, 20 Mar 2018 21:58:59 +0000
Message-ID: <37489.c374771565@nixpkgs.nixlore.dev>
In-Reply-To: <37489@nixpkgs.nixlore.dev>
References: <37489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37489#issuecomment-374771565
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37489&attempt_id=0c3cd7bc-62eb-44aa-9716-1791ab44c3a5)

Attempted: xorg.libxshmfence

Partial log (click to expand)
```
strip is /nix/store/ijmisi52n5wbwybg5ldysa6af01zy5dl-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/rvmgk34i9lh0g8wr73lxd6w2swnwxpb2-libxshmfence-1.3/lib
patching script interpreter paths in /nix/store/rvmgk34i9lh0g8wr73lxd6w2swnwxpb2-libxshmfence-1.3
checking for references to /build in /nix/store/rvmgk34i9lh0g8wr73lxd6w2swnwxpb2-libxshmfence-1.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/wsm688pk2034md9safjnhqd655lmlmc0-libxshmfence-1.3-dev
strip is /nix/store/ijmisi52n5wbwybg5ldysa6af01zy5dl-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/wsm688pk2034md9safjnhqd655lmlmc0-libxshmfence-1.3-dev/lib
patching script interpreter paths in /nix/store/wsm688pk2034md9safjnhqd655lmlmc0-libxshmfence-1.3-dev
checking for references to /build in /nix/store/wsm688pk2034md9safjnhqd655lmlmc0-libxshmfence-1.3-dev...
/nix/store/rvmgk34i9lh0g8wr73lxd6w2swnwxpb2-libxshmfence-1.3
```
