From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kexpand: init at 2017-05-12
Date: Fri, 09 Nov 2018 09:46:26 +0000
Message-ID: <49554.c437306431@nixpkgs.nixlore.dev>
In-Reply-To: <49554@nixpkgs.nixlore.dev>
References: <49554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49554#issuecomment-437306431
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49554&attempt_id=834576b9-56fc-45a2-b1c6-904b4d47f500)

Attempted: kexpand

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/d5l8wgbc66z2glz1bsi13crkfhdwzc11-kexpand-unstable-2017-05-12-bin
shrinking /nix/store/d5l8wgbc66z2glz1bsi13crkfhdwzc11-kexpand-unstable-2017-05-12-bin/bin/kexpand
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d5l8wgbc66z2glz1bsi13crkfhdwzc11-kexpand-unstable-2017-05-12-bin/bin
patching script interpreter paths in /nix/store/d5l8wgbc66z2glz1bsi13crkfhdwzc11-kexpand-unstable-2017-05-12-bin
checking for references to /build in /nix/store/d5l8wgbc66z2glz1bsi13crkfhdwzc11-kexpand-unstable-2017-05-12-bin...
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
/nix/store/d5l8wgbc66z2glz1bsi13crkfhdwzc11-kexpand-unstable-2017-05-12-bin
```
