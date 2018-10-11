From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.09] apacheHttpd: 2.4.34 -> 2.4.35
Date: Thu, 11 Oct 2018 21:47:00 +0000
Message-ID: <48237.c429130234@nixpkgs.nixlore.dev>
In-Reply-To: <48237@nixpkgs.nixlore.dev>
References: <48237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48237#issuecomment-429130234
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48237&attempt_id=de62daf4-6493-4256-91f9-7c834e12fb5a)

Attempted: apacheHttpd

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/4kxmnlqv365dsrcwci68k2sifsd3a88m-apache-httpd-2.4.35-dev
/nix/store/4kxmnlqv365dsrcwci68k2sifsd3a88m-apache-httpd-2.4.35-dev/share/build/config.nice: interpreter directive changed from " /bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/4kxmnlqv365dsrcwci68k2sifsd3a88m-apache-httpd-2.4.35-dev/share/build/instdso.sh: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/4kxmnlqv365dsrcwci68k2sifsd3a88m-apache-httpd-2.4.35-dev/share/build/mkdir.sh: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
gzipping man pages under /nix/store/dqyvlq0r05nrx2sw2ccdymnl56fkli4f-apache-httpd-2.4.35-man/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/dqyvlq0r05nrx2sw2ccdymnl56fkli4f-apache-httpd-2.4.35-man
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/ma9lb5w83lpra6z0bkbml1a5ixa61pz9-apache-httpd-2.4.35-doc
/nix/store/55b4bmlnc5pscv58rln4crp038zc1qb1-apache-httpd-2.4.35
```
