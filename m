From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbs: 1.8 -> 1.12.1
Date: Wed, 07 Nov 2018 12:49:43 +0000
Message-ID: <49869.c436612340@nixpkgs.nixlore.dev>
In-Reply-To: <49869@nixpkgs.nixlore.dev>
References: <49869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49869#issuecomment-436612340
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49869&attempt_id=cddb1358-1fd8-4ff9-8e62-504251a8a126)

Attempted: qbs

Partial log (click to expand)
```
shrinking /nix/store/h8l2kyvxsszcli76587ni9cyp56azj3i-qbs-1.12.1/lib/libqbsqtprofilesetup.so.1.12.1
shrinking /nix/store/h8l2kyvxsszcli76587ni9cyp56azj3i-qbs-1.12.1/lib/libqbscore.so.1.12.1
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h8l2kyvxsszcli76587ni9cyp56azj3i-qbs-1.12.1/lib  /nix/store/h8l2kyvxsszcli76587ni9cyp56azj3i-qbs-1.12.1/libexec  /nix/store/h8l2kyvxsszcli76587ni9cyp56azj3i-qbs-1.12.1/bin
patching script interpreter paths in /nix/store/h8l2kyvxsszcli76587ni9cyp56azj3i-qbs-1.12.1
checking for references to /build in /nix/store/h8l2kyvxsszcli76587ni9cyp56azj3i-qbs-1.12.1...
postPatchMkspecs
postPatchMkspecs
postPatchMkspecs
/nix/store/h8l2kyvxsszcli76587ni9cyp56azj3i-qbs-1.12.1
```
