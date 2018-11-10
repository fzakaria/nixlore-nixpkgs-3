From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mod_wsgi: 4.6.4 -> 4.6.5
Date: Sat, 10 Nov 2018 19:10:41 +0000
Message-ID: <50204.c437612330@nixpkgs.nixlore.dev>
In-Reply-To: <50204@nixpkgs.nixlore.dev>
References: <50204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50204#issuecomment-437612330
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50204&attempt_id=83e7440f-23cc-4f12-8be8-27c435d7d0e4)

Attempted: mod_wsgi

Partial log (click to expand)
```
libtool: install: install src/server/.libs/mod_wsgi.lai /nix/store/kq68zynfgcvb1k8y6wllc5drav7im0bg-mod_wsgi-4.6.5/modules/mod_wsgi.la
libtool: warning: remember to run 'libtool --finish /nix/store/n1w8n3rxrppypjf53qbm701h52ms3808-apache-httpd-2.4.35/modules'
chmod 755 /nix/store/kq68zynfgcvb1k8y6wllc5drav7im0bg-mod_wsgi-4.6.5/modules/mod_wsgi.so
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kq68zynfgcvb1k8y6wllc5drav7im0bg-mod_wsgi-4.6.5
shrinking /nix/store/kq68zynfgcvb1k8y6wllc5drav7im0bg-mod_wsgi-4.6.5/modules/mod_wsgi.so
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/kq68zynfgcvb1k8y6wllc5drav7im0bg-mod_wsgi-4.6.5
checking for references to /build in /nix/store/kq68zynfgcvb1k8y6wllc5drav7im0bg-mod_wsgi-4.6.5...
/nix/store/kq68zynfgcvb1k8y6wllc5drav7im0bg-mod_wsgi-4.6.5
```
