From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] extract_url: init at 1.6.2
Date: Sat, 25 Aug 2018 15:02:26 +0000
Message-ID: <45624.c415975230@nixpkgs.nixlore.dev>
In-Reply-To: <45624@nixpkgs.nixlore.dev>
References: <45624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45624#issuecomment-415975230
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45624&attempt_id=c92d08b5-c58b-4ee3-89c8-3cd533e9c3ea)

Attempted: extract_url

Partial log (click to expand)
```
install -m 644 *.1 /nix/store/gdmjg9fkic2162y54qqabrp6s2y8s821-extract_url-1.6.2/share/man/man1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gdmjg9fkic2162y54qqabrp6s2y8s821-extract_url-1.6.2
gzipping man pages under /nix/store/gdmjg9fkic2162y54qqabrp6s2y8s821-extract_url-1.6.2/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gdmjg9fkic2162y54qqabrp6s2y8s821-extract_url-1.6.2/bin
patching script interpreter paths in /nix/store/gdmjg9fkic2162y54qqabrp6s2y8s821-extract_url-1.6.2
/nix/store/gdmjg9fkic2162y54qqabrp6s2y8s821-extract_url-1.6.2/bin/extract_url: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/p3cg3qswdvq6vdjigs83did8km5dlqk7-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/gdmjg9fkic2162y54qqabrp6s2y8s821-extract_url-1.6.2...
/nix/store/gdmjg9fkic2162y54qqabrp6s2y8s821-extract_url-1.6.2
```
