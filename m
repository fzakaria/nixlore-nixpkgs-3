From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Remove uses of libOnly
Date: Mon, 30 Apr 2018 00:47:54 +0000
Message-ID: <39683.c385295581@nixpkgs.nixlore.dev>
In-Reply-To: <39683@nixpkgs.nixlore.dev>
References: <39683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39683#issuecomment-385295581
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39683&attempt_id=3a628cf6-01d6-4336-844d-cca234faad5b)

Attempted: krb5, libkrb5, pulseaudio

Partial log (click to expand)
```
make: *** [Makefile:1523: all-recurse] Error 1
builder for '/nix/store/hkk5hrpfmjwk98rfqnv4cyjk94yzqah6-krb5-1.15.2.drv' failed with exit code 2
cannot build derivation '/nix/store/mpkzcp5j8wl49jaqac7f798r1pkcwndg-curl-7.59.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2jsl5bg45820m5n2hicms2d6vwar5sw5-cyrus-sasl-2.1.26.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/j33rv0kdygb9cwp84ghia7j7047dfhxq-libmicrohttpd-0.9.59.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/pc9z91l5sjqc8yscp4ldvyh02m8qj33s-openldap-2.4.45.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9cy10g8wm8b8by4sghfqqw0zflryxw63-krb5-1.15.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/c2y7qv64xr1ypj3f3d2di42l8m7pcbal-systemd-238.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/v5ldgwar7cfdabbklwwznn3hxsbxr1p0-pulseaudio-11.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/9cy10g8wm8b8by4sghfqqw0zflryxw63-krb5-1.15.2.drv', '/nix/store/hkk5hrpfmjwk98rfqnv4cyjk94yzqah6-krb5-1.15.2.drv', '/nix/store/v5ldgwar7cfdabbklwwznn3hxsbxr1p0-pulseaudio-11.1.drv' failed
```
