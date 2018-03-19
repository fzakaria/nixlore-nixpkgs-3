From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: 1.6.8 -> 1.7.0
Date: Mon, 19 Mar 2018 05:16:48 +0000
Message-ID: <37340.c374103662@nixpkgs.nixlore.dev>
In-Reply-To: <37340@nixpkgs.nixlore.dev>
References: <37340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37340#issuecomment-374103662
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37340&attempt_id=9d0bf3e2-bb60-4baa-bee2-2a6cf0a5baa6)

Attempted: unbound

Partial log (click to expand)
```
strip is /nix/store/5x9nfqa9sxj1dr9z8ln8sy9q6mhkkcqs-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/g022sn88fmhrmbd09whg1zbrrwb4xgg6-unbound-1.7.0-lib/lib
patching script interpreter paths in /nix/store/g022sn88fmhrmbd09whg1zbrrwb4xgg6-unbound-1.7.0-lib
checking for references to /tmp/nix-build-unbound-1.7.0.drv-0 in /nix/store/g022sn88fmhrmbd09whg1zbrrwb4xgg6-unbound-1.7.0-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/b5w0rqywfy4m3895s9wzckb1z69y2v4i-unbound-1.7.0-man
gzipping man pages under /nix/store/b5w0rqywfy4m3895s9wzckb1z69y2v4i-unbound-1.7.0-man/share/man/
strip is /nix/store/5x9nfqa9sxj1dr9z8ln8sy9q6mhkkcqs-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/b5w0rqywfy4m3895s9wzckb1z69y2v4i-unbound-1.7.0-man
checking for references to /tmp/nix-build-unbound-1.7.0.drv-0 in /nix/store/b5w0rqywfy4m3895s9wzckb1z69y2v4i-unbound-1.7.0-man...
/nix/store/m0kicxi5sk5cmsxh23l9l8aj7ggg02qb-unbound-1.7.0
```
