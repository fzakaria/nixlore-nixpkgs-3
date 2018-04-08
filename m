From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.kmsxx: fix build
Date: Sun, 08 Apr 2018 21:23:51 +0000
Message-ID: <38147.c379583765@nixpkgs.nixlore.dev>
In-Reply-To: <38147@nixpkgs.nixlore.dev>
References: <38147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38147#issuecomment-379583765
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38147&attempt_id=70001596-d439-4ddc-b434-a5606befa09a)

Attempted: python.pkgs.kmsxx, python3.pkgs.kmsxx

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cribficzz9q3nj2jid2dmlbcshm9dmvy-python3.6-kmsxx-2017-10-10
shrinking /nix/store/cribficzz9q3nj2jid2dmlbcshm9dmvy-python3.6-kmsxx-2017-10-10/lib/python3.6/site-packages/pykms/pykms.so
shrinking /nix/store/cribficzz9q3nj2jid2dmlbcshm9dmvy-python3.6-kmsxx-2017-10-10/bin/kmstest
shrinking /nix/store/cribficzz9q3nj2jid2dmlbcshm9dmvy-python3.6-kmsxx-2017-10-10/bin/kmsprint
shrinking /nix/store/cribficzz9q3nj2jid2dmlbcshm9dmvy-python3.6-kmsxx-2017-10-10/bin/fbtest
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/cribficzz9q3nj2jid2dmlbcshm9dmvy-python3.6-kmsxx-2017-10-10/lib  /nix/store/cribficzz9q3nj2jid2dmlbcshm9dmvy-python3.6-kmsxx-2017-10-10/bin
patching script interpreter paths in /nix/store/cribficzz9q3nj2jid2dmlbcshm9dmvy-python3.6-kmsxx-2017-10-10
checking for references to /build in /nix/store/cribficzz9q3nj2jid2dmlbcshm9dmvy-python3.6-kmsxx-2017-10-10...
```
