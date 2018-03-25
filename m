From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?error:_undefined_variable_=E2=80=98placeholder=E2=80=99_at_colo?= =?utf-8?q?rd/default.nix:32:48?=
Date: Sun, 25 Mar 2018 17:28:43 +0000
Message-ID: <37779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37779
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
imac:~ davidak$ nix-env -i wkhtmltopdf
error: undefined variable ‘placeholder’ at /nix/store/gzi9hjqk7lbal4dw0q5k2pjml3pbjkfj-nixpkgs-18.09pre133642.5adec8d6c18/nixpkgs/pkgs/tools/misc/colord/default.nix:32:48
```

cc @jtojnar

### Steps to reproduce

```
imac:~ davidak$ nix-channel --list
nixpkgs https://nixos.org/channels/nixpkgs-unstable

imac:~ davidak$ nix-channel --update
downloading Nix expressions from ‘https://d3g5gsiof5omrk.cloudfront.net/nixpkgs/nixpkgs-18.09pre133642.5adec8d6c18/nixexprs.tar.xz’...
downloading ‘https://d3g5gsiof5omrk.cloudfront.net/nixpkgs/nixpkgs-18.09pre133642.5adec8d6c18/nixexprs.tar.xz’... [1167/10066 KiB, 1164.5 KiB/s]
unpacking channels...
created 2 symlinks in user environment
```

## Technical details

darwin
nixpkgs-unstable channel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37779
