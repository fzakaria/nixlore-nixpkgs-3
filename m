From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm: 4.14.1 -> 4.14.2
Date: Fri, 24 Aug 2018 03:00:10 +0000
Message-ID: <45535.c415636442@nixpkgs.nixlore.dev>
In-Reply-To: <45535@nixpkgs.nixlore.dev>
References: <45535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45535#issuecomment-415636442
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45535&attempt_id=fea5087f-9b99-4930-8d24-b95748adf20c)

Attempted: python27Packages.rpm

Partial log (click to expand)
```
/nix/store/v5i79va81hdjnbb6v73x0a12wax40n9q-rpm-4.14.2/lib/rpm/rpmdb_loadcvt: interpreter directive changed from "/bin/bash" to "/nix/store/zbhk0jhc9y8hmbcax9nvddbik3rgsary-bash-4.4-p23/bin/bash"
/nix/store/v5i79va81hdjnbb6v73x0a12wax40n9q-rpm-4.14.2/lib/rpm/pythondistdeps.py: interpreter directive changed from "/usr/bin/python" to "/nix/store/pscp0gr3ym4h0xrba4wmr2ag3lb4nvjs-python-2.7.15/bin/python"
/nix/store/v5i79va81hdjnbb6v73x0a12wax40n9q-rpm-4.14.2/lib/rpm/desktop-file.prov: interpreter directive changed from "/bin/sh" to "/nix/store/zbhk0jhc9y8hmbcax9nvddbik3rgsary-bash-4.4-p23/bin/sh"
/nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip is /nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip
stripping (with command /nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip and flags -S) in /nix/store/g4a9c7x7ij0rlaz6saxclfycdbyc9aki-rpm-4.14.2-dev/lib
patching script interpreter paths in /nix/store/g4a9c7x7ij0rlaz6saxclfycdbyc9aki-rpm-4.14.2-dev
gzipping man pages under /nix/store/52kqmn336v9pdis9ww8dh49ah0ld1iah-rpm-4.14.2-man/share/man/
/nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip is /nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/52kqmn336v9pdis9ww8dh49ah0ld1iah-rpm-4.14.2-man
/nix/store/v5i79va81hdjnbb6v73x0a12wax40n9q-rpm-4.14.2
```
