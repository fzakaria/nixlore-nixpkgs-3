From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libversion: 2.6.0 -> 2.7.0
Date: Sat, 27 Oct 2018 11:46:05 +0000
Message-ID: <49244.c433613557@nixpkgs.nixlore.dev>
In-Reply-To: <49244@nixpkgs.nixlore.dev>
References: <49244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49244#issuecomment-433613557
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49244&attempt_id=69e08b59-5014-40a2-98b2-71aca63bf27d)

Attempted: libversion

Partial log (click to expand)
```
-- Installing: /nix/store/qvcpwc9mv2hq7429phk569z81xh7nikf-libversion-2.7.0/bin/version_compare
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qvcpwc9mv2hq7429phk569z81xh7nikf-libversion-2.7.0
shrinking /nix/store/qvcpwc9mv2hq7429phk569z81xh7nikf-libversion-2.7.0/bin/version_compare
shrinking /nix/store/qvcpwc9mv2hq7429phk569z81xh7nikf-libversion-2.7.0/lib/libversion.so.0.1.0
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qvcpwc9mv2hq7429phk569z81xh7nikf-libversion-2.7.0/lib  /nix/store/qvcpwc9mv2hq7429phk569z81xh7nikf-libversion-2.7.0/bin
patching script interpreter paths in /nix/store/qvcpwc9mv2hq7429phk569z81xh7nikf-libversion-2.7.0
checking for references to /build in /nix/store/qvcpwc9mv2hq7429phk569z81xh7nikf-libversion-2.7.0...
/nix/store/qvcpwc9mv2hq7429phk569z81xh7nikf-libversion-2.7.0
```
