From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proj: 4.9.3 -> 5.2.0
Date: Thu, 20 Sep 2018 13:16:48 +0000
Message-ID: <46971.c423179153@nixpkgs.nixlore.dev>
In-Reply-To: <46971@nixpkgs.nixlore.dev>
References: <46971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46971#issuecomment-423179153
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46971&attempt_id=afc92861-cbd3-4cd1-8adf-8500b9a46336)

Attempted: proj

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
 /nix/store/zkfqg7icazgz0kj7rff6zdfbcf3v79sa-coreutils-8.29/bin/mkdir -p '/nix/store/365ycjd9dsqkppghz30y3igv6xakw6s4-proj-5.2.0/lib/pkgconfig'
 /nix/store/zkfqg7icazgz0kj7rff6zdfbcf3v79sa-coreutils-8.29/bin/install -c -m 644 proj.pc '/nix/store/365ycjd9dsqkppghz30y3igv6xakw6s4-proj-5.2.0/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-proj-5.2.0.drv-0/proj-5.2.0'
make[1]: Leaving directory '/private/tmp/nix-build-proj-5.2.0.drv-0/proj-5.2.0'
post-installation fixup
gzipping man pages under /nix/store/365ycjd9dsqkppghz30y3igv6xakw6s4-proj-5.2.0/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/365ycjd9dsqkppghz30y3igv6xakw6s4-proj-5.2.0/lib  /nix/store/365ycjd9dsqkppghz30y3igv6xakw6s4-proj-5.2.0/bin
patching script interpreter paths in /nix/store/365ycjd9dsqkppghz30y3igv6xakw6s4-proj-5.2.0
```
