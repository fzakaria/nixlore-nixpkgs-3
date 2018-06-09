From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xidlehook: 0.4.6 -> 0.4.8
Date: Sat, 09 Jun 2018 06:16:12 +0000
Message-ID: <41094.c395943869@nixpkgs.nixlore.dev>
In-Reply-To: <41094@nixpkgs.nixlore.dev>
References: <41094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41094#issuecomment-395943869
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41094&attempt_id=c83bbacc-1e60-4331-8c36-8926cfd2d583)

Attempted: xidlehook

Partial log (click to expand)
```
   Compiling failure v0.1.1
   Compiling xidlehook v0.4.8 (file:///private/tmp/nix-build-xidlehook-0.4.8.drv-0/source)
    Finished release [optimized] target(s) in 22.26 secs
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/r8hmgqk6alahk2wsaq2ag04z2hiam3wr-xidlehook-0.4.8
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/r8hmgqk6alahk2wsaq2ag04z2hiam3wr-xidlehook-0.4.8/bin
patching script interpreter paths in /nix/store/r8hmgqk6alahk2wsaq2ag04z2hiam3wr-xidlehook-0.4.8
/nix/store/r8hmgqk6alahk2wsaq2ag04z2hiam3wr-xidlehook-0.4.8
```
