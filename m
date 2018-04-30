From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Remove uses of libOnly
Date: Mon, 30 Apr 2018 00:46:28 +0000
Message-ID: <39683.c385295482@nixpkgs.nixlore.dev>
In-Reply-To: <39683@nixpkgs.nixlore.dev>
References: <39683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39683#issuecomment-385295482
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39683&attempt_id=33f5e73b-2d08-44c9-b204-01bc3427b246)

Attempted: krb5, libkrb5, pulseaudio

Partial log (click to expand)
```
make: *** [Makefile:1523: all-recurse] Error 1
builder for '/nix/store/5wh2j5gzqp3g36lzz30l2jzvbbj7nzkg-krb5-1.15.2.drv' failed with exit code 2
cannot build derivation '/nix/store/6a451k4z3fn78v5v1zg7mm43ybfhx9ks-curl-7.59.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3gzd1q9244gcfsjxddnpx5hi3l3dsv2s-cyrus-sasl-2.1.26.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wjls65bjzvxbxwnvd9jm4xsgh0x1g886-libmicrohttpd-0.9.59.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ccl6a6j3ddyasm678b3jpr7s92n1xa6d-openldap-2.4.45.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/19ybmj7zd1ah8f9b910dhhfhlgi19kd2-krb5-1.15.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7mwd9sdj1hgr3nwyxaqd80zldxiid4jq-systemd-238.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wpq0l3pc1wx31vp34pi7wdqky8r7p2s4-pulseaudio-11.1.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/19ybmj7zd1ah8f9b910dhhfhlgi19kd2-krb5-1.15.2.drv', '/nix/store/5wh2j5gzqp3g36lzz30l2jzvbbj7nzkg-krb5-1.15.2.drv', '/nix/store/wpq0l3pc1wx31vp34pi7wdqky8r7p2s4-pulseaudio-11.1.drv' failed
```
