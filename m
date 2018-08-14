From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tachyon: Add darwin support
Date: Tue, 14 Aug 2018 04:42:24 +0000
Message-ID: <45006.c412752891@nixpkgs.nixlore.dev>
In-Reply-To: <45006@nixpkgs.nixlore.dev>
References: <45006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45006#issuecomment-412752891
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45006&attempt_id=ebb604eb-82ce-49e5-8152-b72b9a3d98a6)

Attempted: tachyon

Partial log (click to expand)
```
Build Complete
make[1]: Leaving directory '/private/tmp/nix-build-tachyon-0.99b2.drv-0/tachyon/unix'
installing
post-installation fixup
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/x6vydz05z0xfiv12n6n7gcamsq0krnqd-tachyon-0.99b2/lib  /nix/store/x6vydz05z0xfiv12n6n7gcamsq0krnqd-tachyon-0.99b2/bin
patching script interpreter paths in /nix/store/x6vydz05z0xfiv12n6n7gcamsq0krnqd-tachyon-0.99b2
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/x6vydz05z0xfiv12n6n7gcamsq0krnqd-tachyon-0.99b2
```
