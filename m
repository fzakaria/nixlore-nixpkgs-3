From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neomutt: 20180323 -> 20180512
Date: Mon, 14 May 2018 08:13:28 +0000
Message-ID: <40476.c388733308@nixpkgs.nixlore.dev>
In-Reply-To: <40476@nixpkgs.nixlore.dev>
References: <40476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40476#issuecomment-388733308
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40476&attempt_id=87f0be71-a09d-41ab-a9e5-a5fe3791fda7)

Attempted: neomutt

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/wgjnb9mpyzp3dhgmzwkrjmf7ybzyxqsx-neomutt-20180512/libexec  /nix/store/wgjnb9mpyzp3dhgmzwkrjmf7ybzyxqsx-neomutt-20180512/bin
patching script interpreter paths in /nix/store/wgjnb9mpyzp3dhgmzwkrjmf7ybzyxqsx-neomutt-20180512
/nix/store/wgjnb9mpyzp3dhgmzwkrjmf7ybzyxqsx-neomutt-20180512/libexec/neomutt/smime_keys: interpreter directive changed from " /usr/bin/perl -w" to "/nix/store/13fsgz2l89qflb0ycc5lyxgigpral6g6-perl-5.24.3/bin/perl -w"
/nix/store/wgjnb9mpyzp3dhgmzwkrjmf7ybzyxqsx-neomutt-20180512/share/doc/neomutt/keybase/verify.sh: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/wgjnb9mpyzp3dhgmzwkrjmf7ybzyxqsx-neomutt-20180512/share/doc/neomutt/keybase/pgpverify.sh: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/wgjnb9mpyzp3dhgmzwkrjmf7ybzyxqsx-neomutt-20180512/share/doc/neomutt/keybase/pgpdecrypt.sh: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/wgjnb9mpyzp3dhgmzwkrjmf7ybzyxqsx-neomutt-20180512/share/doc/neomutt/keybase/install.sh: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/wgjnb9mpyzp3dhgmzwkrjmf7ybzyxqsx-neomutt-20180512/share/doc/neomutt/keybase/decrypt.sh: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/wgjnb9mpyzp3dhgmzwkrjmf7ybzyxqsx-neomutt-20180512...
/nix/store/wgjnb9mpyzp3dhgmzwkrjmf7ybzyxqsx-neomutt-20180512
```
