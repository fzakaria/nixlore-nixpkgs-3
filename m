From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doh-proxy: init at 0.0.8
Date: Wed, 31 Oct 2018 13:02:42 +0000
Message-ID: <49158.c434678036@nixpkgs.nixlore.dev>
In-Reply-To: <49158@nixpkgs.nixlore.dev>
References: <49158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49158#issuecomment-434678036
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49158&attempt_id=a6cceeac-0924-4f31-8f9b-c77bdfe91ed9)

Attempted: doh-proxy

Partial log (click to expand)
```
Successfully installed aioh2-0.2.2
/build/aioh2-0.2.2
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1ij5shfiz6zcss3hqg7fb8ik84hx6gb1-python3.6-aioh2-0.2.2
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1ij5shfiz6zcss3hqg7fb8ik84hx6gb1-python3.6-aioh2-0.2.2/lib
patching script interpreter paths in /nix/store/1ij5shfiz6zcss3hqg7fb8ik84hx6gb1-python3.6-aioh2-0.2.2
checking for references to /build in /nix/store/1ij5shfiz6zcss3hqg7fb8ik84hx6gb1-python3.6-aioh2-0.2.2...
cannot build derivation '/nix/store/rdg9ablk6w5xmd31b564v5rg3f14s27n-doh-proxy-0.0.8.drv': 1 dependencies couldn't be built
error: build of '/nix/store/rdg9ablk6w5xmd31b564v5rg3f14s27n-doh-proxy-0.0.8.drv' failed
```
