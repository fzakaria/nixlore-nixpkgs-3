From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proselint: 0.9.0 -> 0.10.0
Date: Wed, 01 Aug 2018 20:13:17 +0000
Message-ID: <44313.c409706661@nixpkgs.nixlore.dev>
In-Reply-To: <44313@nixpkgs.nixlore.dev>
References: <44313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44313#issuecomment-409706661
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44313&attempt_id=1d3eb5c2-20c4-4288-8b1c-a167685bcf54)

Attempted: proselint

Partial log (click to expand)
```
  The script proselint is installed in '/nix/store/5kpm9mznq4y7cvr6vkas3k4734gfkcwf-proselint-0.10.0/bin' which is not on PATH.
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed proselint-0.10.0
/private/tmp/nix-build-proselint-0.10.0.drv-0/proselint-0.10.0
post-installation fixup
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/5kpm9mznq4y7cvr6vkas3k4734gfkcwf-proselint-0.10.0/lib  /nix/store/5kpm9mznq4y7cvr6vkas3k4734gfkcwf-proselint-0.10.0/bin
patching script interpreter paths in /nix/store/5kpm9mznq4y7cvr6vkas3k4734gfkcwf-proselint-0.10.0
wrapping `/nix/store/5kpm9mznq4y7cvr6vkas3k4734gfkcwf-proselint-0.10.0/bin/proselint'...
/nix/store/5kpm9mznq4y7cvr6vkas3k4734gfkcwf-proselint-0.10.0
```
