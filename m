From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/63] Python: last major updates package set
Date: Tue, 27 Feb 2018 01:03:58 +0000
Message-ID: <35680.c368709016@nixpkgs.nixlore.dev>
In-Reply-To: <35680@nixpkgs.nixlore.dev>
References: <35680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35680#issuecomment-368709016
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35680&attempt_id=be1297a7-4529-4672-becb-3e8ee6dad599)

Partial log (click to expand)
```
cannot build derivation ‘/nix/store/aqk99b66zxwdi2zqf433jr8pzmkwa921-gdbm-1.14.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/4wbj5ipf3v2ckm40ffrc8gsn2rs5fd0r-perl-5.24.3.drv’: 3 dependencies couldn't be built
cannot build derivation ‘/nix/store/27ynssd8l7ycwaznnl5bv69j6g12d5pd-pkg-config-0.29.2.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/3pfpawzf383lrphp7a5vs908ds4ixgsp-python-setup-hook.sh.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/bkx5iiqxsm58n184djlzsnxdrbsw1pi0-sqlite-3.22.0.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/lamd8ygp9v33wvjrgq1qblw7ia9jm4h8-ncurses-6.1.drv’: 4 dependencies couldn't be built
cannot build derivation ‘/nix/store/s5aizwn66yhyibxfh3d12xpd84z27lwi-openssl-1.0.2n.drv’: 3 dependencies couldn't be built
cannot build derivation ‘/nix/store/7sv2rl7j3zmvp88kal2s58vjwzg1wi32-readline-6.3p08.drv’: 3 dependencies couldn't be built
cannot build derivation ‘/nix/store/k6v2ql9l21dl51ny31ii78qhpbyn3dbj-python-2.7.14.drv’: 10 dependencies couldn't be built
error: build of ‘/nix/store/k6v2ql9l21dl51ny31ii78qhpbyn3dbj-python-2.7.14.drv’ failed
```
