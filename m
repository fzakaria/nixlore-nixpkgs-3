From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdbm: avoid a warning on Darwin
Date: Fri, 10 Aug 2018 17:29:57 +0000
Message-ID: <44875.c412151493@nixpkgs.nixlore.dev>
In-Reply-To: <44875@nixpkgs.nixlore.dev>
References: <44875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44875#issuecomment-412151493
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44875&attempt_id=388a7edc-df9e-4f83-80db-55585b567305)

Attempted: gdbm

Partial log (click to expand)
```
  /nix/store/cg5r2hamxlm0ih6sqhi5il09m29cag8v-lzip-1.20.drv
  /nix/store/szm1gb2rws64f7l5ygdmicdj3n8xqbsw-ed-1.14.2.drv
  /nix/store/r39cd13msi8cfbs67rgkzp7qqx6w9zp8-patch-2.7.6.drv
  /nix/store/ympq4d3qh2qxxd4cjqv1p3fgqh85m277-bzip2-1.0.6.0.1.drv
  /nix/store/yw7hq6snqbvd8qjsl2cpx1fw6zkckisy-findutils-4.6.0.drv
  /nix/store/zflrs3dxnmbz8fmdrph0lriadjyj71jy-paxctl-0.9.drv
  /nix/store/98dn9azrdggh9i1c5g8qxjaj96cznma2-stdenv-linux.drv
  /nix/store/9bavj1rxl0gbj4dyzka3yl3671wk1r1y-gdbm-1.17.drv
waiting for locks or build slots...
/nix/store/hmh2p1f7ryx3fjjc7i6281mjpm87q0fm-gdbm-1.17
```
