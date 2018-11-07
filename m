From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] falkon: enable qtwayland
Date: Wed, 07 Nov 2018 08:18:34 +0000
Message-ID: <49806.c436541024@nixpkgs.nixlore.dev>
In-Reply-To: <49806@nixpkgs.nixlore.dev>
References: <49806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49806#issuecomment-436541024
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49806&attempt_id=2538c0cb-3ad0-4570-a8d2-426022f051ea)

Attempted: falkon

Partial log (click to expand)
```
shrinking /nix/store/s95i0n1zrpgbi1vvw7glryjp720wkzds-falkon-3.0.1/lib/qt-5.11/plugins/falkon/KWalletPasswords.so
shrinking /nix/store/s95i0n1zrpgbi1vvw7glryjp720wkzds-falkon-3.0.1/lib/qt-5.11/plugins/falkon/ImageFinder.so
shrinking /nix/store/s95i0n1zrpgbi1vvw7glryjp720wkzds-falkon-3.0.1/lib/libFalkonPrivate.so.3.0.1
shrinking /nix/store/s95i0n1zrpgbi1vvw7glryjp720wkzds-falkon-3.0.1/bin/falkon
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s95i0n1zrpgbi1vvw7glryjp720wkzds-falkon-3.0.1/lib  /nix/store/s95i0n1zrpgbi1vvw7glryjp720wkzds-falkon-3.0.1/bin
patching script interpreter paths in /nix/store/s95i0n1zrpgbi1vvw7glryjp720wkzds-falkon-3.0.1
checking for references to /build in /nix/store/s95i0n1zrpgbi1vvw7glryjp720wkzds-falkon-3.0.1...
postPatchMkspecs
postPatchMkspecs
```
