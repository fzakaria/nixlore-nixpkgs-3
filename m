From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doh-proxy: init at 0.0.8
Date: Tue, 30 Oct 2018 17:29:36 +0000
Message-ID: <49158.c434396286@nixpkgs.nixlore.dev>
In-Reply-To: <49158@nixpkgs.nixlore.dev>
References: <49158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49158#issuecomment-434396286
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49158&attempt_id=eaf87d0a-547a-4d8f-9061-4882dc237a13)

Attempted: doh-proxy

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sddrdknjc7hgzxj4fz5sl45lng7dhs7j-python3.6-pytest-aiohttp-0.3.0
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sddrdknjc7hgzxj4fz5sl45lng7dhs7j-python3.6-pytest-aiohttp-0.3.0/lib
patching script interpreter paths in /nix/store/sddrdknjc7hgzxj4fz5sl45lng7dhs7j-python3.6-pytest-aiohttp-0.3.0
checking for references to /build in /nix/store/sddrdknjc7hgzxj4fz5sl45lng7dhs7j-python3.6-pytest-aiohttp-0.3.0...
pytestcachePhase
cannot build derivation '/nix/store/6rlva1b7wr66f3k0yj19g48lb3458pfz-python3.6-aiohttp_remotes-0.1.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/rdg9ablk6w5xmd31b564v5rg3f14s27n-doh-proxy-0.0.8.drv': 1 dependencies couldn't be built
error: build of '/nix/store/rdg9ablk6w5xmd31b564v5rg3f14s27n-doh-proxy-0.0.8.drv' failed
```
