From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent: 4.1.0 -> 4.1.1
Date: Wed, 30 May 2018 18:30:46 +0000
Message-ID: <41266.c393269427@nixpkgs.nixlore.dev>
In-Reply-To: <41266@nixpkgs.nixlore.dev>
References: <41266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41266#issuecomment-393269427
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41266&attempt_id=61febea0-215b-455f-a92c-026926beeb59)

Attempted: qbittorrent

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/f7xq1m1krv8qi30bqq38s56dqgvc8c1c-qbittorrent-4.1.1
shrinking /nix/store/f7xq1m1krv8qi30bqq38s56dqgvc8c1c-qbittorrent-4.1.1/bin/qbittorrent
gzipping man pages under /nix/store/f7xq1m1krv8qi30bqq38s56dqgvc8c1c-qbittorrent-4.1.1/share/man/
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f7xq1m1krv8qi30bqq38s56dqgvc8c1c-qbittorrent-4.1.1/bin
patching script interpreter paths in /nix/store/f7xq1m1krv8qi30bqq38s56dqgvc8c1c-qbittorrent-4.1.1
checking for references to /build in /nix/store/f7xq1m1krv8qi30bqq38s56dqgvc8c1c-qbittorrent-4.1.1...
postPatchMkspecs
/nix/store/f7xq1m1krv8qi30bqq38s56dqgvc8c1c-qbittorrent-4.1.1
```
