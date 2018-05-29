From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stunnel: 5.45 -> 5.46
Date: Tue, 29 May 2018 23:43:59 +0000
Message-ID: <41232.c392983217@nixpkgs.nixlore.dev>
In-Reply-To: <41232@nixpkgs.nixlore.dev>
References: <41232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41232#issuecomment-392983217
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41232&attempt_id=78024a5c-ffaf-4e68-bbd9-894ad8ec1471)

Attempted: stunnel

Partial log (click to expand)
```
*********************************************************
make[3]: Leaving directory '/private/tmp/nix-build-stunnel-5.46.drv-0/stunnel-5.46'
make[2]: Leaving directory '/private/tmp/nix-build-stunnel-5.46.drv-0/stunnel-5.46'
make[1]: Leaving directory '/private/tmp/nix-build-stunnel-5.46.drv-0/stunnel-5.46'
post-installation fixup
gzipping man pages under /nix/store/d7776v74xf33fccw96jr1i9yzndjj854-stunnel-5.46/share/man/
strip is /nix/store/r5mcn9vqq80v5pfqp45d7290cis7dwp4-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/d7776v74xf33fccw96jr1i9yzndjj854-stunnel-5.46/lib  /nix/store/d7776v74xf33fccw96jr1i9yzndjj854-stunnel-5.46/bin
patching script interpreter paths in /nix/store/d7776v74xf33fccw96jr1i9yzndjj854-stunnel-5.46
/nix/store/d7776v74xf33fccw96jr1i9yzndjj854-stunnel-5.46
```
