From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotests: init at 1.5.2
Date: Sat, 17 Feb 2018 06:34:32 +0000
Message-ID: <33431.c366421326@nixpkgs.nixlore.dev>
In-Reply-To: <33431@nixpkgs.nixlore.dev>
References: <33431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33431#issuecomment-366421326
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33431&attempt_id=08c9dc45-83b3-4557-8d3d-621fbf0f3bc9)

Partial log (click to expand)
```
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/rb49803svrgwiwrvi1bymw1aknbr1m4p-gotests-1.5.2-bin/bin
patching script interpreter paths in /nix/store/rb49803svrgwiwrvi1bymw1aknbr1m4p-gotests-1.5.2-bin
checking for references to /build in /nix/store/rb49803svrgwiwrvi1bymw1aknbr1m4p-gotests-1.5.2-bin...
cannot find section .dynamic
shrinking RPATHs of ELF executables and libraries in /nix/store/bdmnhhykfhald46fg1dz6zb39555z118-gotests-1.5.2
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/bdmnhhykfhald46fg1dz6zb39555z118-gotests-1.5.2
checking for references to /build in /nix/store/bdmnhhykfhald46fg1dz6zb39555z118-gotests-1.5.2...
/nix/store/rb49803svrgwiwrvi1bymw1aknbr1m4p-gotests-1.5.2-bin
```
