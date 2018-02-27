From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lnav: 0.8.2 -> 0.8.3
Date: Tue, 27 Feb 2018 06:32:38 +0000
Message-ID: <35829.c368762451@nixpkgs.nixlore.dev>
In-Reply-To: <35829@nixpkgs.nixlore.dev>
References: <35829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35829#issuecomment-368762451
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35829&attempt_id=cfa579e7-c897-44df-a6de-c45468ebb6be)

Partial log (click to expand)
```
make[1]: Leaving directory '/tmp/nix-build-lnav-0.8.3.drv-0/lnav-0.8.3'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/14wbn5qpd1jxqwwbcjdr7jg9fq9qs659-lnav-0.8.3
shrinking /nix/store/14wbn5qpd1jxqwwbcjdr7jg9fq9qs659-lnav-0.8.3/bin/lnav
gzipping man pages under /nix/store/14wbn5qpd1jxqwwbcjdr7jg9fq9qs659-lnav-0.8.3/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/14wbn5qpd1jxqwwbcjdr7jg9fq9qs659-lnav-0.8.3/bin 
patching script interpreter paths in /nix/store/14wbn5qpd1jxqwwbcjdr7jg9fq9qs659-lnav-0.8.3
checking for references to /tmp/nix-build-lnav-0.8.3.drv-0 in /nix/store/14wbn5qpd1jxqwwbcjdr7jg9fq9qs659-lnav-0.8.3...
/nix/store/14wbn5qpd1jxqwwbcjdr7jg9fq9qs659-lnav-0.8.3
```
