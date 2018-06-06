From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bat: support darwin
Date: Wed, 06 Jun 2018 00:33:48 +0000
Message-ID: <41503.c394902854@nixpkgs.nixlore.dev>
In-Reply-To: <41503@nixpkgs.nixlore.dev>
References: <41503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41503#issuecomment-394902854
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41503&attempt_id=634af42f-99a0-4067-9f74-380f0814f9c8)

Attempted: bat

Partial log (click to expand)
```
test test_snapshots ... ok

test result: ok. 1 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out

installing
post-installation fixup
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/3dwi3sljj8pqzmnb2asypkj49hpmvxc5-bat-0.4.1/bin
patching script interpreter paths in /nix/store/3dwi3sljj8pqzmnb2asypkj49hpmvxc5-bat-0.4.1
/nix/store/3dwi3sljj8pqzmnb2asypkj49hpmvxc5-bat-0.4.1
```
