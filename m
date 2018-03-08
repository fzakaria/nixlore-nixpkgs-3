From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gifsicle: 1.90 -> 1.91
Date: Thu, 08 Mar 2018 16:31:26 +0000
Message-ID: <36536.c371541879@nixpkgs.nixlore.dev>
In-Reply-To: <36536@nixpkgs.nixlore.dev>
References: <36536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36536#issuecomment-371541879
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36536&attempt_id=aa1e7fa2-d452-49f0-b576-0a635f0b78f1)

Partial log (click to expand)
```
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/mkdir -p '/nix/store/81mclad1pcw2l1mzrqc63qnwyimwhyp8-gifsicle-1.91/share/man/man1'
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c -m 644 gifsicle.1 gifdiff.1 '/nix/store/81mclad1pcw2l1mzrqc63qnwyimwhyp8-gifsicle-1.91/share/man/man1'
make[2]: Leaving directory '/private/tmp/nix-build-gifsicle-1.91.drv-0/gifsicle-1.91'
make[1]: Leaving directory '/private/tmp/nix-build-gifsicle-1.91.drv-0/gifsicle-1.91'
post-installation fixup
gzipping man pages under /nix/store/81mclad1pcw2l1mzrqc63qnwyimwhyp8-gifsicle-1.91/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/81mclad1pcw2l1mzrqc63qnwyimwhyp8-gifsicle-1.91/bin
patching script interpreter paths in /nix/store/81mclad1pcw2l1mzrqc63qnwyimwhyp8-gifsicle-1.91
/nix/store/81mclad1pcw2l1mzrqc63qnwyimwhyp8-gifsicle-1.91
```
