From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] eid-mw: 4.1.19 -> 4.4.1
Date: Sat, 05 May 2018 22:03:35 +0000
Message-ID: <40012.c386838265@nixpkgs.nixlore.dev>
In-Reply-To: <40012@nixpkgs.nixlore.dev>
References: <40012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40012#issuecomment-386838265
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40012&attempt_id=1d49dca2-4812-456c-86ea-908e9e46b081)

Attempted: eid-mw

Partial log (click to expand)
```
shrinking /nix/store/ab67x283f97nv5idr0wg6asb4j53d4nx-eid-mw-4.4.1/libexec/beid-changepin
shrinking /nix/store/ab67x283f97nv5idr0wg6asb4j53d4nx-eid-mw-4.4.1/libexec/beid-askpin
shrinking /nix/store/ab67x283f97nv5idr0wg6asb4j53d4nx-eid-mw-4.4.1/lib/libeidviewer.so.0.1.0
shrinking /nix/store/ab67x283f97nv5idr0wg6asb4j53d4nx-eid-mw-4.4.1/lib/libbeidpkcs11.so.0.0.0
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ab67x283f97nv5idr0wg6asb4j53d4nx-eid-mw-4.4.1/lib  /nix/store/ab67x283f97nv5idr0wg6asb4j53d4nx-eid-mw-4.4.1/libexec  /nix/store/ab67x283f97nv5idr0wg6asb4j53d4nx-eid-mw-4.4.1/bin
patching script interpreter paths in /nix/store/ab67x283f97nv5idr0wg6asb4j53d4nx-eid-mw-4.4.1
/nix/store/ab67x283f97nv5idr0wg6asb4j53d4nx-eid-mw-4.4.1/bin/eid-nssdb: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/ab67x283f97nv5idr0wg6asb4j53d4nx-eid-mw-4.4.1...
/nix/store/ab67x283f97nv5idr0wg6asb4j53d4nx-eid-mw-4.4.1
```
