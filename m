From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] [18.03] firefox-{esr,} 60
Date: Sat, 12 May 2018 09:17:58 +0000
Message-ID: <40396.c388542152@nixpkgs.nixlore.dev>
In-Reply-To: <40396@nixpkgs.nixlore.dev>
References: <40396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40396#issuecomment-388542152
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40396&attempt_id=c5553d4c-1b76-469e-86bc-082533f85c63)

Attempted: nspr, nss, sqlite

Partial log (click to expand)
```
    df 0a 33 3d 79 ac c6 12 0e 56
    e4 29 c7 d2
moduleSpec configdir='' certPrefix='' keyPrefix='' secmod='' flags=noCertDB, noModDB
Generate a DSA key pair ...
Moving /nix/store/vgplmqd3wymass20b019lvkgavis5xya-nss-3.36.1/bin to /nix/store/sqi0vgallrlwiv15dlilk7bsfd2zjlr4-nss-3.36.1-tools/bin
rmdir: failed to remove '/nix/store/vgplmqd3wymass20b019lvkgavis5xya-nss-3.36.1': Directory not empty
Moving /nix/store/sqi0vgallrlwiv15dlilk7bsfd2zjlr4-nss-3.36.1-tools/bin/nss-config to /nix/store/7bp4c3c6hhh7lqqp8zj6xjjpw002jaca-nss-3.36.1-dev/bin/nss-config
rmdir: failed to remove '/nix/store/sqi0vgallrlwiv15dlilk7bsfd2zjlr4-nss-3.36.1-tools/bin': Directory not empty
Moving /nix/store/vgplmqd3wymass20b019lvkgavis5xya-nss-3.36.1/lib/libcrmf.a to /nix/store/7bp4c3c6hhh7lqqp8zj6xjjpw002jaca-nss-3.36.1-dev/lib/libcrmf.a
rmdir: failed to remove '/nix/store/vgplmqd3wymass20b019lvkgavis5xya-nss-3.36.1/lib': Directory not empty
```
