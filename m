From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] extract_url: init at 1.6.2
Date: Sat, 25 Aug 2018 14:08:25 +0000
Message-ID: <45624.c415971750@nixpkgs.nixlore.dev>
In-Reply-To: <45624@nixpkgs.nixlore.dev>
References: <45624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45624#issuecomment-415971750
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45624&attempt_id=5e0dd76f-948d-435d-b28b-53a75de86f3a)

Attempted: extract_url

Partial log (click to expand)
```
# install-man
/usr/bin/install -m 755 -d /nix/store/3rbbblj36p2irk5zdavia8zpz5wkxq9v-extract_url-1.6.2/share/man/man1
/usr/bin/install -m 644 *.1 /nix/store/3rbbblj36p2irk5zdavia8zpz5wkxq9v-extract_url-1.6.2/share/man/man1
post-installation fixup
gzipping man pages under /nix/store/3rbbblj36p2irk5zdavia8zpz5wkxq9v-extract_url-1.6.2/share/man/
strip is /nix/store/vvbmqsh5ikrxkiwj71dwfbzcwf4bfav8-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/3rbbblj36p2irk5zdavia8zpz5wkxq9v-extract_url-1.6.2/bin
patching script interpreter paths in /nix/store/3rbbblj36p2irk5zdavia8zpz5wkxq9v-extract_url-1.6.2
/nix/store/3rbbblj36p2irk5zdavia8zpz5wkxq9v-extract_url-1.6.2/bin/extract_url: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/23hk7xnx502nxl8p9j7jsb3f7mhmywmd-perl-5.28.0/bin/perl"
/nix/store/3rbbblj36p2irk5zdavia8zpz5wkxq9v-extract_url-1.6.2
```
