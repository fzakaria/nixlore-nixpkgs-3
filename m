From: "Eternity-Yarr" <Eternity-Yarr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang-3.4 fails on NixOps deployed Hetzner machine
Date: Tue, 07 Oct 2014 10:40:55 +0000
Message-ID: <1830.c58166103@nixpkgs.nixlore.dev>
In-Reply-To: <1830@nixpkgs.nixlore.dev>
References: <1830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1830#issuecomment-58166103
X-GitHub-Login: Eternity-Yarr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Of course it's plenty of this libraries in system:

```
$ find /nix/store/ -name 'crt1.o'
/nix/store/i11d0d4015p0vbdnjq7lb509v9pwp049-glibc-2.19/lib/crt1.o
/nix/store/dxiikqgygkyfx0b3dz57zavcwps9bpnx-glibc-2.19/lib/crt1.o
/nix/store/7qmdz2pgyb1mipg1hg14pca59z93kr7x-user-environment/lib64/crt1.o
/nix/store/7qmdz2pgyb1mipg1hg14pca59z93kr7x-user-environment/lib/crt1.o
/nix/store/lnfp8jmncx424zxf7da05pixn4igr619-system-path/lib/crt1.o
/nix/store/qk8rhpvcvs8ipdw4yrw33h7ciqqk6nca-system-path/lib/crt1.o
/nix/store/25m2mbl58yrrpnw4vxq277bag10hx641-glibc-2.19/lib/crt1.o
/nix/store/d2ri9cwvlfg1i29fla2hmzfv8bw0v71h-system-path/lib/crt1.o
/nix/store/5jwk9g4vvdh385v6ypbvb14kx5468cyj-system-path/lib/crt1.o
/nix/store/c8lg3m5mr246fvlx6xsrxa0sykv4l9pg-bootstrap-tools/lib/crt1.o
/nix/store/s22q0fjz2rbm8psipcf3v4pf21zhqwk9-system-path/lib/crt1.o
/nix/store/jgvjv5gy4h8iqfd4jpvzgamyb8av5wi2-system-path/lib/crt1.o
/nix/store/2qxfkpizvnz2i6ssfxjqjv4zm1d6k86l-system-path/lib/crt1.o
/nix/store/ywxpkmy9kagcsvbjjhi46pr4xwpd6sfm-glibc-2.19/lib/crt1.o
/nix/store/i8i2rd2k92j134pqcghlbpr54awk2qck-system-path/lib/crt1.o
/nix/store/bzja3c0ky9rzpsqwm3ma52m37n6zx4q8-system-path/lib/crt1.o
/nix/store/138f4zn03d1cmqb5vc3ib6v2ybambhgm-bootstrap-tools/lib/crt1.o
/nix/store/hn7vv8zrbigslpks24jlinf2qkxzk0b1-bootstrap-tools/lib/crt1.o
/nix/store/ikc9iziqc2rldacnbb2cdh7bdc1b2c3n-glibc-2.19/lib/crt1.o
/nix/store/9g4k2hcyg28hli6y9v4qfihgyfqgfv8c-system-path/lib/crt1.o
/nix/store/48v6z4i2mw35q3746ianwfblnbq1qldl-system-path/lib/crt1.o
```
