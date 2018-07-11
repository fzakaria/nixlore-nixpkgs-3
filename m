From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: backport fix
Date: Wed, 11 Jul 2018 20:47:06 +0000
Message-ID: <43234.c404304096@nixpkgs.nixlore.dev>
In-Reply-To: <43234@nixpkgs.nixlore.dev>
References: <43234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43234#issuecomment-404304096
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43234&attempt_id=2feffc2b-c872-4be3-99e3-3193b7053268)

Attempted: openblas

Partial log (click to expand)
```
Install OK!
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pbxlydwa1frsywbghflgznrhaqvcsakk-openblas-0.3.1
shrinking /nix/store/pbxlydwa1frsywbghflgznrhaqvcsakk-openblas-0.3.1/lib/libopenblasp-r0.3.1.so
strip is /nix/store/fzsyclvxz1p2ia83caniy93v8cwarg0j-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pbxlydwa1frsywbghflgznrhaqvcsakk-openblas-0.3.1/lib  /nix/store/pbxlydwa1frsywbghflgznrhaqvcsakk-openblas-0.3.1/bin
patching script interpreter paths in /nix/store/pbxlydwa1frsywbghflgznrhaqvcsakk-openblas-0.3.1
checking for references to /build in /nix/store/pbxlydwa1frsywbghflgznrhaqvcsakk-openblas-0.3.1...
/nix/store/pbxlydwa1frsywbghflgznrhaqvcsakk-openblas-0.3.1
```
