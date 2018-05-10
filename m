From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] misc packages: Fewer crossAttrs
Date: Thu, 10 May 2018 19:37:10 +0000
Message-ID: <40294.c388161843@nixpkgs.nixlore.dev>
In-Reply-To: <40294@nixpkgs.nixlore.dev>
References: <40294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40294#issuecomment-388161843
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40294&attempt_id=841bdb03-f575-436e-bc7a-757831a13e4a)

Attempted: gcc, groff, libmsgpack, libpcap, librsync, libvpx, tcpdump

Partial log (click to expand)
```
cannot build derivation '/nix/store/lpz4j5scx8ag8ixsc05x4fzd90djyp96-intltool-0.51.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/yy7mrzkd520a2l0ycp6m839qwafmspa8-gnome-doc-utils-0.20.10.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/rn1ski5hxkg2k9ywq00jnlamcfrdr9k4-shadow-4.5.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/3svml4j4dw1if2bf4f1dl6qc0r4qry2q-util-linux-2.32.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/hq39i8g8954gnrqkpvj4m5pd31mkls1y-e2fsprogs-1.44.1.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/kjzwsahw1w56bh157kmfih71pgnalgwr-libarchive-3.3.2.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/ckkg2xzjprcdqpds0kz573g6ysxcvsjq-cmake-3.10.2.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/lnq4haadj77by4wv0ps8mc5vmv6p9dwx-libmsgpack-2.1.5.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/jbzq7bahn92lwhzqqdlrdgvagb666cp5-librsync-2.0.2.drv': 6 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/7dzm6nhxgjwkwgnf4k4phhfmgfh1q158-libvpx-1.7.0.drv', '/nix/store/crijbbsg166w7vh74mkfk1a8g0a7vwbd-gcc-wrapper-7.3.0.drv', '/nix/store/iqvp1fdpd6a3z80ifybwabbxhf7xz61j-tcpdump-4.9.2.drv', '/nix/store/jbzq7bahn92lwhzqqdlrdgvagb666cp5-librsync-2.0.2.drv', '/nix/store/lnq4haadj77by4wv0ps8mc5vmv6p9dwx-libmsgpack-2.1.5.drv', '/nix/store/yxff8ai43jz76q07clw4kj8j57xnapf6-groff-1.22.3.drv', '/nix/store/z2ifsv5j7n5pc9pgsm0nf2ycdya8g7af-libpcap-1.8.1.drv' failed
```
