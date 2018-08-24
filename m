From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pidgin-sipe: 1.23.2 -> 1.23.3
Date: Fri, 24 Aug 2018 06:32:55 +0000
Message-ID: <45547.c415665223@nixpkgs.nixlore.dev>
In-Reply-To: <45547@nixpkgs.nixlore.dev>
References: <45547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45547#issuecomment-415665223
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45547&attempt_id=22940db7-713b-49f7-ac09-56535d350d2d)

Attempted: pidgin-sipe

Partial log (click to expand)
```
 15869872   2244 -rwxr-xr-x   1  nixbld   nixbld    2294008 Aug 24 06:32 /nix/store/mwpr4g5nxm3629wz0d0ranfl7gjycl7b-pidgin-sipe-1.23.3/lib/purple-2/libsipe.so
 15869873      4 -rwxr-xr-x   1  nixbld   nixbld       3404 Aug 24 06:32 /nix/store/mwpr4g5nxm3629wz0d0ranfl7gjycl7b-pidgin-sipe-1.23.3/lib/purple-2/libsipe.la
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mwpr4g5nxm3629wz0d0ranfl7gjycl7b-pidgin-sipe-1.23.3
shrinking /nix/store/mwpr4g5nxm3629wz0d0ranfl7gjycl7b-pidgin-sipe-1.23.3/lib/purple-2/libsipe.so
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
stripping (with command /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip and flags -S) in /nix/store/mwpr4g5nxm3629wz0d0ranfl7gjycl7b-pidgin-sipe-1.23.3/lib
patching script interpreter paths in /nix/store/mwpr4g5nxm3629wz0d0ranfl7gjycl7b-pidgin-sipe-1.23.3
checking for references to /build in /nix/store/mwpr4g5nxm3629wz0d0ranfl7gjycl7b-pidgin-sipe-1.23.3...
```
