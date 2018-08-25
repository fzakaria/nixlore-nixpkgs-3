From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Elm 0.19
Date: Sat, 25 Aug 2018 11:26:45 +0000
Message-ID: <45448.c415962822@nixpkgs.nixlore.dev>
In-Reply-To: <45448@nixpkgs.nixlore.dev>
References: <45448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45448#issuecomment-415962822
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45448&attempt_id=4b597b51-6a6d-46de-bbaf-1f8f2cf64470)

Attempted: elmPackages

Partial log (click to expand)
```
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y41846kz1286wgy0mf15dgzb47lll4n2-elm-0.19.0/bin
patching script interpreter paths in /nix/store/y41846kz1286wgy0mf15dgzb47lll4n2-elm-0.19.0
checking for references to /build in /nix/store/y41846kz1286wgy0mf15dgzb47lll4n2-elm-0.19.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/09fahwlfq4zijyavk7bvjlkf08xh6agq-elm-0.19.0-doc
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/09fahwlfq4zijyavk7bvjlkf08xh6agq-elm-0.19.0-doc
checking for references to /build in /nix/store/09fahwlfq4zijyavk7bvjlkf08xh6agq-elm-0.19.0-doc...
/nix/store/y41846kz1286wgy0mf15dgzb47lll4n2-elm-0.19.0
/nix/store/rf7jqpp5nx3lwlwdvb0xr3g5dhfrq32r-elm-format-0.8.0
```
