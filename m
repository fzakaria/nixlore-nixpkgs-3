From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [rdy]iproute: allow to load ebpf programs
Date: Tue, 07 Aug 2018 17:21:22 +0000
Message-ID: <44598.c411135064@nixpkgs.nixlore.dev>
In-Reply-To: <44598@nixpkgs.nixlore.dev>
References: <44598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44598#issuecomment-411135064
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44598&attempt_id=da860077-8633-4afd-8000-830e06ee7abd)

Attempted: iproute

Partial log (click to expand)
```
cannot build derivation '/nix/store/zf5j3k9hvqpsrja8x5qdkdjhw6bq56dg-libnftnl-1.1.1.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/arwnrb7cqmr6y8sw6ws4vdq5yxh2iic3-perl5.28.0-gettext-1.07.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/yqjsskzcpy39lm33184hp3zy5fmld3ay-automake-1.16.1.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/br51zr3vwdbh6frcf65x9zx9d7ihzvwj-help2man-1.47.6.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/svjah6a7fzxx0j2b27jsjn2l3p0g8pxh-libtool-2.4.6.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/f2ybi2inv6a68x7djq8ywill7lhxwdxx-hook.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/ls7g56il1y7iqwmwhpwcp5lhcmdcmij5-flex-2.6.4.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/92ipibnkxsv93krjly6998m2pb4yfc6g-iptables-1.6.2.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/5ah1bmnrd4fpbknfaa40816c1gagqd3p-iproute2-4.17.0.drv': 8 dependencies couldn't be built
error: build of '/nix/store/5ah1bmnrd4fpbknfaa40816c1gagqd3p-iproute2-4.17.0.drv' failed
```
