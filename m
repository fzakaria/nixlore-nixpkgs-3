From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cups-zj-58: init at 2018-02-22
Date: Fri, 23 Feb 2018 17:02:50 +0000
Message-ID: <35401.c368071178@nixpkgs.nixlore.dev>
In-Reply-To: <35401@nixpkgs.nixlore.dev>
References: <35401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35401#issuecomment-368071178
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35401&attempt_id=ff6ef8cd-7614-47f2-8d76-f5ac18d68714)

Partial log (click to expand)
```
gcc  -o rastertozj rastertozj.o -lcupsimage -lcups
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/r84vc3k9pshy8wcvk4a8s94r62aha088-cups-zj-58-2018-02-22
shrinking /nix/store/r84vc3k9pshy8wcvk4a8s94r62aha088-cups-zj-58-2018-02-22/lib/cups/filter/rastertozj
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/r84vc3k9pshy8wcvk4a8s94r62aha088-cups-zj-58-2018-02-22/lib 
patching script interpreter paths in /nix/store/r84vc3k9pshy8wcvk4a8s94r62aha088-cups-zj-58-2018-02-22
checking for references to /tmp/nix-build-cups-zj-58-2018-02-22.drv-0 in /nix/store/r84vc3k9pshy8wcvk4a8s94r62aha088-cups-zj-58-2018-02-22...
/nix/store/r84vc3k9pshy8wcvk4a8s94r62aha088-cups-zj-58-2018-02-22
```
