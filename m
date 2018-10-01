From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra.xf86videodummy: init at 0.3.8
Date: Mon, 01 Oct 2018 19:12:36 +0000
Message-ID: <43562.c426027771@nixpkgs.nixlore.dev>
In-Reply-To: <43562@nixpkgs.nixlore.dev>
References: <43562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43562#issuecomment-426027771
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43562&attempt_id=9b645aa9-f877-4b0e-9471-4a2f7ae2641f)

Attempted: xpra.xf86videodummy

Partial log (click to expand)
```
No package 'xorg-server' found

Consider adjusting the PKG_CONFIG_PATH environment variable if you
installed software in a non-standard prefix.

Alternatively, you may set the environment variables XORG_CFLAGS
and XORG_LIBS to avoid the need to call pkg-config.
See the pkg-config man page for more details.
builder for '/nix/store/rk15nkw8s69b1qrwkjqq9pp2v79hr7dc-xpra-xf86videodummy-0.3.8-1.drv' failed with exit code 1
error: build of '/nix/store/rk15nkw8s69b1qrwkjqq9pp2v79hr7dc-xpra-xf86videodummy-0.3.8-1.drv' failed
```
