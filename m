From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 18.09: kubernetes: 1.10.5 -> 1.11.3
Date: Thu, 13 Sep 2018 10:04:24 +0000
Message-ID: <46598.c420953857@nixpkgs.nixlore.dev>
In-Reply-To: <46598@nixpkgs.nixlore.dev>
References: <46598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46598#issuecomment-420953857
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46598&attempt_id=ddbf2f97-1ab6-47a0-8a5d-f876820ad7ea)

Attempted: kubernetes

Partial log (click to expand)
```
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/9b0jl3jxsvn6yjr31clyrnp84gmm96bf-kubernetes-1.11.3-man
checking for references to /build in /nix/store/9b0jl3jxsvn6yjr31clyrnp84gmm96bf-kubernetes-1.11.3-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/zcxdv1m57cvjgb58g47imwhkkjzmpw27-kubernetes-1.11.3-pause
shrinking /nix/store/zcxdv1m57cvjgb58g47imwhkkjzmpw27-kubernetes-1.11.3-pause/bin/pause
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zcxdv1m57cvjgb58g47imwhkkjzmpw27-kubernetes-1.11.3-pause/bin
patching script interpreter paths in /nix/store/zcxdv1m57cvjgb58g47imwhkkjzmpw27-kubernetes-1.11.3-pause
checking for references to /build in /nix/store/zcxdv1m57cvjgb58g47imwhkkjzmpw27-kubernetes-1.11.3-pause...
/nix/store/7gps6k51jr6jancgr3l8009z3ahjp01z-kubernetes-1.11.3
```
