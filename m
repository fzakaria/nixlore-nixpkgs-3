From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] znc: 1.6.6 -> 1.7.0
Date: Mon, 07 May 2018 03:14:04 +0000
Message-ID: <40055.c386946183@nixpkgs.nixlore.dev>
In-Reply-To: <40055@nixpkgs.nixlore.dev>
References: <40055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40055#issuecomment-386946183
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40055&attempt_id=d00c7f18-7f67-434c-8447-bd4cc9b59dc4)

Attempted: znc

Partial log (click to expand)
```
shrinking /nix/store/g2bq6v7ww2fnrk3z2wcmhc8vcdnsiz1c-znc-1.7.0/lib/znc/alias.so
shrinking /nix/store/g2bq6v7ww2fnrk3z2wcmhc8vcdnsiz1c-znc-1.7.0/lib/znc/adminlog.so
shrinking /nix/store/g2bq6v7ww2fnrk3z2wcmhc8vcdnsiz1c-znc-1.7.0/bin/znc
gzipping man pages under /nix/store/g2bq6v7ww2fnrk3z2wcmhc8vcdnsiz1c-znc-1.7.0/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g2bq6v7ww2fnrk3z2wcmhc8vcdnsiz1c-znc-1.7.0/lib  /nix/store/g2bq6v7ww2fnrk3z2wcmhc8vcdnsiz1c-znc-1.7.0/bin
patching script interpreter paths in /nix/store/g2bq6v7ww2fnrk3z2wcmhc8vcdnsiz1c-znc-1.7.0
/nix/store/g2bq6v7ww2fnrk3z2wcmhc8vcdnsiz1c-znc-1.7.0/bin/znc-buildmod: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/g2bq6v7ww2fnrk3z2wcmhc8vcdnsiz1c-znc-1.7.0...
/nix/store/g2bq6v7ww2fnrk3z2wcmhc8vcdnsiz1c-znc-1.7.0
```
