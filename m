From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doclifter: 2.15 -> 2.17
Date: Mon, 26 Feb 2018 04:19:29 +0000
Message-ID: <35611.c368386117@nixpkgs.nixlore.dev>
In-Reply-To: <35611@nixpkgs.nixlore.dev>
References: <35611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35611#issuecomment-368386117
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35611&attempt_id=1f3353e6-813b-4307-8f4e-772a6a0c08fe)

Partial log (click to expand)
```
gzip <doclifter.1 >/nix/store/w4pqldfnf75lpy2zxx7qim3nkxj3ggcp-doclifter-2.17/share/man/man1/doclifter.1.gz
rm doclifter.1
post-installation fixup
gzipping man pages under /nix/store/w4pqldfnf75lpy2zxx7qim3nkxj3ggcp-doclifter-2.17/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/w4pqldfnf75lpy2zxx7qim3nkxj3ggcp-doclifter-2.17/bin
patching script interpreter paths in /nix/store/w4pqldfnf75lpy2zxx7qim3nkxj3ggcp-doclifter-2.17
/nix/store/w4pqldfnf75lpy2zxx7qim3nkxj3ggcp-doclifter-2.17/bin/manlifter: interpreter directive changed from "/usr/bin/python -u" to "/nix/store/4llw0i5jbb7p5n0r58w9z0azqgx5wk09-python-2.7.14/bin/python -u"
/nix/store/w4pqldfnf75lpy2zxx7qim3nkxj3ggcp-doclifter-2.17/bin/doclifter: interpreter directive changed from "/usr/bin/env python" to "/nix/store/4llw0i5jbb7p5n0r58w9z0azqgx5wk09-python-2.7.14/bin/python"
/nix/store/w4pqldfnf75lpy2zxx7qim3nkxj3ggcp-doclifter-2.17
```
