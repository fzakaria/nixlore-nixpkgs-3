From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utillinux: 2.32 -> 2.32.1
Date: Tue, 17 Jul 2018 17:52:14 +0000
Message-ID: <43646.c405669633@nixpkgs.nixlore.dev>
In-Reply-To: <43646@nixpkgs.nixlore.dev>
References: <43646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43646#issuecomment-405669633
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43646&attempt_id=dd513bee-1a18-45db-be81-7bc387fb366a)

Attempted: pkgsMusl.utillinuxMinimal

Partial log (click to expand)
```
cannot build derivation '/nix/store/q14bqsmkyisnqjgqpzi1qaq8mmwd4hm2-perl-HTTP-Negotiate-6.01.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/l13g2nl48x0snabc5y72q28n8lm0wdzp-python2.7-setuptools-39.2.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/ql02fx17vqz7b5rf025cr3a2i9bylcq6-linux-pam-1.3.0.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/xx6cb8kli5lr29ba0v790kkb6y819l67-perl-libwww-perl-6.34.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/ky1dxqfwd0hg5gikcmb88ydw4pf2c3fw-perl-XML-Parser-2.44.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/wpnyk7igxkjpx1xi1hcxb6g7kdjaas1v-intltool-0.51.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/x1cb1ynv233257waln79kl1kgxidvjc2-gnome-doc-utils-0.20.10.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/3hkb1bjavv694mlrjyyrdans8l2h4kk3-shadow-4.5.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/3p07hs38k0ls3m3ih6zpv2w6xv6jj0vc-util-linux-2.32.1.drv': 6 dependencies couldn't be built
error: build of '/nix/store/3p07hs38k0ls3m3ih6zpv2w6xv6jj0vc-util-linux-2.32.1.drv' failed
```
