From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sec: 2.7.12 -> 2.8.0
Date: Thu, 06 Sep 2018 20:18:50 +0000
Message-ID: <46199.c419227451@nixpkgs.nixlore.dev>
In-Reply-To: <46199@nixpkgs.nixlore.dev>
References: <46199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46199#issuecomment-419227451
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46199&attempt_id=3e423456-6d21-44f5-98d5-d68491cee7ba)

Attempted: sec

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/c7a5088cn8c2y3vsvbmyk4nrsrdrpd0l-sec-2.8.0
gzipping man pages under /nix/store/c7a5088cn8c2y3vsvbmyk4nrsrdrpd0l-sec-2.8.0/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c7a5088cn8c2y3vsvbmyk4nrsrdrpd0l-sec-2.8.0/bin
patching script interpreter paths in /nix/store/c7a5088cn8c2y3vsvbmyk4nrsrdrpd0l-sec-2.8.0
/nix/store/c7a5088cn8c2y3vsvbmyk4nrsrdrpd0l-sec-2.8.0/bin/sec: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/p3cg3qswdvq6vdjigs83did8km5dlqk7-perl-5.28.0/bin/perl -w"
checking for references to /build in /nix/store/c7a5088cn8c2y3vsvbmyk4nrsrdrpd0l-sec-2.8.0...
/nix/store/c7a5088cn8c2y3vsvbmyk4nrsrdrpd0l-sec-2.8.0
```
