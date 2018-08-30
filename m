From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] extract_url: init at 1.6.2
Date: Thu, 30 Aug 2018 15:08:09 +0000
Message-ID: <45624.c417353920@nixpkgs.nixlore.dev>
In-Reply-To: <45624@nixpkgs.nixlore.dev>
References: <45624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45624#issuecomment-417353920
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45624&attempt_id=2971333f-970b-4da0-b079-7ea35ef74cf4)

Attempted: extract_url

Partial log (click to expand)
```
install -m 644 *.1 /nix/store/4fbbjhcz0a6zkbj544a099hmcxa127n7-extract_url-1.6.2/share/man/man1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4fbbjhcz0a6zkbj544a099hmcxa127n7-extract_url-1.6.2
gzipping man pages under /nix/store/4fbbjhcz0a6zkbj544a099hmcxa127n7-extract_url-1.6.2/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4fbbjhcz0a6zkbj544a099hmcxa127n7-extract_url-1.6.2/bin
patching script interpreter paths in /nix/store/4fbbjhcz0a6zkbj544a099hmcxa127n7-extract_url-1.6.2
/nix/store/4fbbjhcz0a6zkbj544a099hmcxa127n7-extract_url-1.6.2/bin/extract_url: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/p3cg3qswdvq6vdjigs83did8km5dlqk7-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/4fbbjhcz0a6zkbj544a099hmcxa127n7-extract_url-1.6.2...
/nix/store/4fbbjhcz0a6zkbj544a099hmcxa127n7-extract_url-1.6.2
```
