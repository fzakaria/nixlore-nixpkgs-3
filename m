From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensubdiv: 3.3.1 -> 3.3.2
Date: Wed, 18 Jul 2018 16:36:26 +0000
Message-ID: <43746.c405995847@nixpkgs.nixlore.dev>
In-Reply-To: <43746@nixpkgs.nixlore.dev>
References: <43746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43746#issuecomment-405995847
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43746&attempt_id=03976230-8476-439a-ab58-2186720d984b)

Attempted: opensubdiv

Partial log (click to expand)
```
shrinking /nix/store/plbv2v9pnr21gxq8mba8w3skxjiq8dk1-opensubdiv-3.3.2/lib/libosdCPU.so.3.3.2
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/plbv2v9pnr21gxq8mba8w3skxjiq8dk1-opensubdiv-3.3.2/lib  /nix/store/plbv2v9pnr21gxq8mba8w3skxjiq8dk1-opensubdiv-3.3.2/bin
patching script interpreter paths in /nix/store/plbv2v9pnr21gxq8mba8w3skxjiq8dk1-opensubdiv-3.3.2
checking for references to /build in /nix/store/plbv2v9pnr21gxq8mba8w3skxjiq8dk1-opensubdiv-3.3.2...
shrinking RPATHs of ELF executables and libraries in /nix/store/s6ylpmqrl340vsv6kskksg8g60hhyay4-opensubdiv-3.3.2-dev
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/s6ylpmqrl340vsv6kskksg8g60hhyay4-opensubdiv-3.3.2-dev
checking for references to /build in /nix/store/s6ylpmqrl340vsv6kskksg8g60hhyay4-opensubdiv-3.3.2-dev...
/nix/store/plbv2v9pnr21gxq8mba8w3skxjiq8dk1-opensubdiv-3.3.2
```
