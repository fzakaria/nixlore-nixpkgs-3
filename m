From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpd: 2.4.29 -> 2.4.32
Date: Tue, 20 Mar 2018 06:23:17 +0000
Message-ID: <37406.c374489159@nixpkgs.nixlore.dev>
In-Reply-To: <37406@nixpkgs.nixlore.dev>
References: <37406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37406#issuecomment-374489159
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37406&attempt_id=27936cbd-36e7-4097-ba69-4e75367ccd1e)

Attempted: apacheHttpd

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/6l37lmxayi4n5zkbf7f0nlljsi396x8r-apache-httpd-2.4.32-man
gzipping man pages under /nix/store/6l37lmxayi4n5zkbf7f0nlljsi396x8r-apache-httpd-2.4.32-man/share/man/
strip is /nix/store/ijmisi52n5wbwybg5ldysa6af01zy5dl-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/6l37lmxayi4n5zkbf7f0nlljsi396x8r-apache-httpd-2.4.32-man
checking for references to /build in /nix/store/6l37lmxayi4n5zkbf7f0nlljsi396x8r-apache-httpd-2.4.32-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/rvwmwd4bacj01a2z2j45jcwcam0d9bjj-apache-httpd-2.4.32-doc
strip is /nix/store/ijmisi52n5wbwybg5ldysa6af01zy5dl-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/rvwmwd4bacj01a2z2j45jcwcam0d9bjj-apache-httpd-2.4.32-doc
checking for references to /build in /nix/store/rvwmwd4bacj01a2z2j45jcwcam0d9bjj-apache-httpd-2.4.32-doc...
/nix/store/h5k0bl2iy9dfzs20lax0n0xv6mv6xxrb-apache-httpd-2.4.32
```
