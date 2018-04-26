From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-personalization: 1.18.1 -> 1.19.0
Date: Thu, 26 Apr 2018 03:51:20 +0000
Message-ID: <39519.c384504684@nixpkgs.nixlore.dev>
In-Reply-To: <39519@nixpkgs.nixlore.dev>
References: <39519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39519#issuecomment-384504684
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39519&attempt_id=af5a9b94-2aa9-422d-af70-8084877462b2)

Attempted: yubikey-personalization

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-yubikey-personalization-1.19.0.drv-0/ykpers-1.19.0/tests'
make[1]: Leaving directory '/private/tmp/nix-build-yubikey-personalization-1.19.0.drv-0/ykpers-1.19.0/tests'
post-installation fixup
gzipping man pages under /nix/store/6zlpzlvx19fcr3myr9xi8rlhg3hb71h9-yubikey-personalization-1.19.0/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/6zlpzlvx19fcr3myr9xi8rlhg3hb71h9-yubikey-personalization-1.19.0/lib  /nix/store/6zlpzlvx19fcr3myr9xi8rlhg3hb71h9-yubikey-personalization-1.19.0/bin
patching script interpreter paths in /nix/store/6zlpzlvx19fcr3myr9xi8rlhg3hb71h9-yubikey-personalization-1.19.0
/nix/store/6zlpzlvx19fcr3myr9xi8rlhg3hb71h9-yubikey-personalization-1.19.0/lib/libykpers-1.1.dylib: fixing dylib
/nix/store/6zlpzlvx19fcr3myr9xi8rlhg3hb71h9-yubikey-personalization-1.19.0
```
