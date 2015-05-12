From: "shen390s" <shen390s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: re-run of nixos-rebuild may be failed if the first run of nixos-rebuild failed
Date: Tue, 12 May 2015 02:29:10 +0000
Message-ID: <7806.c101104349@nixpkgs.nixlore.dev>
In-Reply-To: <7806@nixpkgs.nixlore.dev>
References: <7806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7806#issuecomment-101104349
X-GitHub-Login: shen390s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

information from nix-store $(which nixos-rebuild)
[root@pc13x:/nix/store]#  nix-store -qR $(which nixos-rebuild)
/nix/store/qwwxgsg6l33lhx0v75mgmb077qggh8yl-linux-headers-3.12.32
/nix/store/la5imi1602jxhpds9675n2n2d0683lbq-glibc-2.20
/nix/store/584hmj4dvlp9aj9n4kcc52a5wz1aq9ac-zlib-1.2.8
/nix/store/lg4pnma41vc1vvlb4qsriphk7sq4762r-gcc-4.8.3
/nix/store/jd3gggw5bs3a6sbjnwhjapcqr8g78f5c-attr-2.4.47
/nix/store/c2p56z920h4mxw12pjw053sqfhhh0l0y-acl-2.2.52
/nix/store/wc472nw0kyw0iwgl6352ii5czxd97js2-coreutils-8.23
/nix/store/g9ybksy400pfn7fncw8dqfnz6m7fdyrk-perl-5.20.1
/nix/store/r5sxfcwq9324xvcd1z312kb9kkddqvld-bash-4.3-p30
/nix/store/2x9j7m0amgkhjg5wc8kw5qz0nxbj5iji-openssl-1.0.1m
/nix/store/56wza7bidg7xcvwqia1n4z2z6v39sh75-sqlite-3.8.7.4
/nix/store/d4b4avbsbcz4hbf35r1270rdkfk7gf7y-perl-DBI-1.631
/nix/store/45pawzla9avx638da2ik38kx9izr8cdj-perl-DBD-SQLite-1.44
/nix/store/7rlvlgy875zs98y3rz06mmnaaa66vbr7-xz-5.0.7
/nix/store/z0mhv10hyby5iza7024qcv2cmq3zx15s-libssh2-1.4.3
/nix/store/glz6p2cvfbhpjzqa6dxb9fi2chi93xsw-curl-7.42.0
/nix/store/ahnd93rm9fyia8zcxsncd49ik7qps1gr-perl-WWW-Curl-4.17
/nix/store/dqmh55k38i24h9xnb4qb5pqggfl4dvxm-bzip2-1.0.6
/nix/store/rygv74phd82c106qynz7l0rmg4rvrlzd-gnutar-1.27.1
/nix/store/sr65fbmyvsrzd4vbgvx1pkqm6a04hzas-gzip-1.6
/nix/store/x8l1vvq8fbwlx1iizf5sx2blb4fqcrlh-boehm-gc-7.2f
/nix/store/4kz3b6q83z1zqdrwp700ajqh66zyn3f2-nix-1.8
/nix/store/z5m93j90697jm3rl3l850nj3anzab0h9-nixos-rebuild

curl version 7.42.0 caused the problem

I will try to upgrade to the newest 14.12
