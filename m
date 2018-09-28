From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exempi: patch CVE-2018-12648, enable tests
Date: Fri, 28 Sep 2018 21:36:25 +0000
Message-ID: <47496.c425573075@nixpkgs.nixlore.dev>
In-Reply-To: <47496@nixpkgs.nixlore.dev>
References: <47496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47496#issuecomment-425573075
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47496&attempt_id=183cb918-07e9-4d9d-ad66-802bfab44729)

Attempted: exempi

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/akikgla70hgckah4c1pa0jzwzkmqih3z-exempi-2.4.5
shrinking /nix/store/akikgla70hgckah4c1pa0jzwzkmqih3z-exempi-2.4.5/lib/libexempi.so.3.4.5
shrinking /nix/store/akikgla70hgckah4c1pa0jzwzkmqih3z-exempi-2.4.5/bin/exempi
gzipping man pages under /nix/store/akikgla70hgckah4c1pa0jzwzkmqih3z-exempi-2.4.5/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/akikgla70hgckah4c1pa0jzwzkmqih3z-exempi-2.4.5/lib  /nix/store/akikgla70hgckah4c1pa0jzwzkmqih3z-exempi-2.4.5/bin
patching script interpreter paths in /nix/store/akikgla70hgckah4c1pa0jzwzkmqih3z-exempi-2.4.5
checking for references to /build in /nix/store/akikgla70hgckah4c1pa0jzwzkmqih3z-exempi-2.4.5...
/nix/store/akikgla70hgckah4c1pa0jzwzkmqih3z-exempi-2.4.5
```
