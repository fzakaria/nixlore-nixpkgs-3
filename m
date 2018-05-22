From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sqlite: 3.22.0 -> 3.23.1
Date: Tue, 22 May 2018 21:34:07 +0000
Message-ID: <40626.c391148269@nixpkgs.nixlore.dev>
In-Reply-To: <40626@nixpkgs.nixlore.dev>
References: <40626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40626#issuecomment-391148269
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40626&attempt_id=981ae293-ad6b-4c82-a8bd-62f6d7bba2fa)

Attempted: sqlite

Partial log (click to expand)
```
cannot build derivation '/nix/store/q0q0223jhyxf3kk59wiybpsf8680lbmx-libiconv-osx-10.11.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/4jzzwqsqrji0cr7s4nyfgxi4nch39baa-perl-5.24.3.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/bzsnba0d8yvcm081zayjylxaly41vwfg-openssl-1.0.2o.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/srxh9ygnzlakgzln1m5g5j223l8lkfxr-pkg-config-0.29.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/3wwzrfrfqmmvnvdrd07zkgjd9wpfikgs-libssh2-1.8.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/l9xrfhzdc7j4mvjjcfn4dss8wcd54xhs-nghttp2-1.24.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/sbnbi7mwcj84d3j4i5vbydqi8bix93d5-curl-7.60.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/kdx2kl9m4vnjs4lk7xhzsmqdar8v1vxi-sqlite-autoconf-3230100.tar.gz.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/919hzd71iv9nw4j8l7lgjd31ghwq7g3p-sqlite-3.23.1.drv': 4 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/919hzd71iv9nw4j8l7lgjd31ghwq7g3p-sqlite-3.23.1.drv' failed
```
