From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seafile-client: 6.2.3 -> 6.2.4
Date: Mon, 20 Aug 2018 15:10:39 +0000
Message-ID: <45148.c414351709@nixpkgs.nixlore.dev>
In-Reply-To: <45148@nixpkgs.nixlore.dev>
References: <45148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45148#issuecomment-414351709
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45148&attempt_id=3329acec-896d-48dd-9836-235310ed19ab)

Attempted: seafile-client, seafile-shared

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/9gbsgmgmbnhr0m7xmpd37ikm8cxp33ir-seafile-client-6.2.4
shrinking /nix/store/9gbsgmgmbnhr0m7xmpd37ikm8cxp33ir-seafile-client-6.2.4/bin/.seafile-applet-wrapped
strip is /nix/store/553rihc190vsyy8b22iqcq25a6489h8y-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9gbsgmgmbnhr0m7xmpd37ikm8cxp33ir-seafile-client-6.2.4/bin
patching script interpreter paths in /nix/store/9gbsgmgmbnhr0m7xmpd37ikm8cxp33ir-seafile-client-6.2.4
checking for references to /build in /nix/store/9gbsgmgmbnhr0m7xmpd37ikm8cxp33ir-seafile-client-6.2.4...
postPatchMkspecs
postPatchMkspecs
/nix/store/9gbsgmgmbnhr0m7xmpd37ikm8cxp33ir-seafile-client-6.2.4
/nix/store/i5vvljl0ciw2i4hda5l8fibcf9487bm0-seafile-shared-6.2.4
```
