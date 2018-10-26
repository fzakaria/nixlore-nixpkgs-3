From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fakeroot: 1.22 -> 1.23
Date: Fri, 26 Oct 2018 22:57:16 +0000
Message-ID: <49191.c433564499@nixpkgs.nixlore.dev>
In-Reply-To: <49191@nixpkgs.nixlore.dev>
References: <49191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49191#issuecomment-433564499
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49191&attempt_id=43c04420-314b-4b5c-98b8-3946781bca84)

Attempted: fakeroot, hylafaxplus

Partial log (click to expand)
```
shrinking /nix/store/4i50nqp12w2yg7kidn50kj5c1b1hjr3c-hylafaxplus-5.6.1/bin/faxstat
shrinking /nix/store/4i50nqp12w2yg7kidn50kj5c1b1hjr3c-hylafaxplus-5.6.1/lib/libfaxserver.so.5.6.1
shrinking /nix/store/4i50nqp12w2yg7kidn50kj5c1b1hjr3c-hylafaxplus-5.6.1/lib/libfaxutil.so.5.6.1
gzipping man pages under /nix/store/4i50nqp12w2yg7kidn50kj5c1b1hjr3c-hylafaxplus-5.6.1/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4i50nqp12w2yg7kidn50kj5c1b1hjr3c-hylafaxplus-5.6.1/lib  /nix/store/4i50nqp12w2yg7kidn50kj5c1b1hjr3c-hylafaxplus-5.6.1/bin
patching script interpreter paths in /nix/store/4i50nqp12w2yg7kidn50kj5c1b1hjr3c-hylafaxplus-5.6.1
checking for references to /build in /nix/store/4i50nqp12w2yg7kidn50kj5c1b1hjr3c-hylafaxplus-5.6.1...
/nix/store/lwjisayr1x272xfgv6v0nm3b95jdpkfi-fakeroot-1.23
/nix/store/4i50nqp12w2yg7kidn50kj5c1b1hjr3c-hylafaxplus-5.6.1
```
