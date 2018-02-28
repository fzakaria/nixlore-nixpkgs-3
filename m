From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencpn: 4.2.0 -> 4.8.2
Date: Wed, 28 Feb 2018 02:30:00 +0000
Message-ID: <35932.c369100004@nixpkgs.nixlore.dev>
In-Reply-To: <35932@nixpkgs.nixlore.dev>
References: <35932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35932#issuecomment-369100004
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35932&attempt_id=b1401eed-a1fd-4186-8e28-08615a23de44)

Partial log (click to expand)
```
applying patch /nix/store/r6sjxxbg9rpsm58rji4xq474rfidp0mg-clang.patch
patching file tests/test.cpp
Hunk #1 FAILED at 479.
1 out of 2 hunks FAILED -- saving rejects to file tests/test.cpp.rej
builder for '/nix/store/677rn7ffcw238vb7b42ksxc6d1z3g9xm-libjack2-1.9.12.drv' failed with exit code 1
cannot build derivation '/nix/store/fb17mp2s217q81yy8w16c7fwk67cravs-portaudio-190600-20161030.drv': 1 dependencies couldn't be built
100 56.4M    0 56.4M    0     0  3705k      0 --:--:--  0:00:15 --:--:-- 8834k
unpacking source archive /private/tmp/nix-build-source.drv-0/v4.8.2.tar.gz
cannot build derivation '/nix/store/6ijq7hahqiph6hi7jmfqvcf415zqg3sq-opencpn-4.8.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/6ijq7hahqiph6hi7jmfqvcf415zqg3sq-opencpn-4.8.2.drv' failed
```
