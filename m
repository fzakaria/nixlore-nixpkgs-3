From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libdigidoc, libdigidocpp, qdigidoc updates
Date: Fri, 10 Aug 2018 11:22:48 +0000
Message-ID: <43068.c412054640@nixpkgs.nixlore.dev>
In-Reply-To: <43068@nixpkgs.nixlore.dev>
References: <43068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43068#issuecomment-412054640
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43068&attempt_id=b1b9f5c2-a4b2-4dbe-8bea-19bc8a1ba8a3)

Attempted: libdigidoc, libdigidocpp, qdigidoc

Partial log (click to expand)
```
shrinking /nix/store/sq2d9mffqlng4fxl9pirj90hcpmbzrwx-qdigidoc-3.13.6/bin/.qdigidocclient-wrapped
gzipping man pages under /nix/store/sq2d9mffqlng4fxl9pirj90hcpmbzrwx-qdigidoc-3.13.6/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sq2d9mffqlng4fxl9pirj90hcpmbzrwx-qdigidoc-3.13.6/bin
patching script interpreter paths in /nix/store/sq2d9mffqlng4fxl9pirj90hcpmbzrwx-qdigidoc-3.13.6
checking for references to /build in /nix/store/sq2d9mffqlng4fxl9pirj90hcpmbzrwx-qdigidoc-3.13.6...
postPatchMkspecs
/nix/store/5721l7lmaxyyknn385jpfr0367knj10d-libdigidoc-3.10.4
/nix/store/652mw8mw3pz8p83q61lp22har2ksrfc5-libdigidocpp-3.13.6
/nix/store/sq2d9mffqlng4fxl9pirj90hcpmbzrwx-qdigidoc-3.13.6
```
