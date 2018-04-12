From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introducing NetBSD userland
Date: Thu, 12 Apr 2018 06:39:43 +0000
Message-ID: <38822.c380695327@nixpkgs.nixlore.dev>
In-Reply-To: <38822@nixpkgs.nixlore.dev>
References: <38822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38822#issuecomment-380695327
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38822&attempt_id=ba43a822-b774-4d31-9db0-e43d658ac339)

Attempted: cvs

The following builds were skipped because they don't evaluate on x86_64-darwin: musl

Partial log (click to expand)
```
cannot build derivation '/nix/store/mqyzvqx3mwzgrx3cjgn9iv2h83f1mjy3-openssl-1.0.2o.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/mrzp3jdaflqcx2ilwzmjri8n15zsasdy-pkg-config-0.29.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/8ada41yqdadqddljnbyjq0x3qn9xjakv-texinfo-6.5.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/rm6flz7rpiy62p2njgm03dqxzhqj2jib-libssh2-1.8.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/vgmg9zaaqiz1h5wmpq0rv6d0amb4lk41-nano-2.9.4.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/7gyhznhgn6dn4f6qggaadzy3vyvv46vq-nghttp2-1.24.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/p22mz8rn6yri9bay5dz3xyhpfmzf7hcf-curl-7.59.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/7w08nwc12mm4qbk8f5fkaszs6r0g6xna-vasnprintf-high-sierra-fix.diff.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/c3ygi7i9ic4pfkm43dqf3ydz2rhy18qf-cvs-1.12.13.drv': 4 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/c3ygi7i9ic4pfkm43dqf3ydz2rhy18qf-cvs-1.12.13.drv' failed
```
