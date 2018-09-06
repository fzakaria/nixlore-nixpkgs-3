From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] phrasendrescher: 1.0 -> 1.2.2c
Date: Thu, 06 Sep 2018 22:05:46 +0000
Message-ID: <46215.c419256504@nixpkgs.nixlore.dev>
In-Reply-To: <46215@nixpkgs.nixlore.dev>
References: <46215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46215#issuecomment-419256504
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46215&attempt_id=b64a0334-c6b6-421d-bd11-65d494688623)

Attempted: phrasendrescher

Partial log (click to expand)
```
test -z "/nix/store/5fbvm1bsdy8jc4g8wqr6hz4ka2pix8h0-phrasendrescher-1.2.2b/share/man/man1" || /nix/store/zkfqg7icazgz0kj7rff6zdfbcf3v79sa-coreutils-8.29/bin/mkdir -p "/nix/store/5fbvm1bsdy8jc4g8wqr6hz4ka2pix8h0-phrasendrescher-1.2.2b/share/man/man1"
 /nix/store/zkfqg7icazgz0kj7rff6zdfbcf3v79sa-coreutils-8.29/bin/install -c -m 644 'man/pd.1' '/nix/store/5fbvm1bsdy8jc4g8wqr6hz4ka2pix8h0-phrasendrescher-1.2.2b/share/man/man1/pd.1'
make[2]: Leaving directory '/private/tmp/nix-build-phrasendrescher-1.2.2b.drv-0/phrasendrescher-1.2.2b'
make[1]: Leaving directory '/private/tmp/nix-build-phrasendrescher-1.2.2b.drv-0/phrasendrescher-1.2.2b'
post-installation fixup
gzipping man pages under /nix/store/5fbvm1bsdy8jc4g8wqr6hz4ka2pix8h0-phrasendrescher-1.2.2b/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/5fbvm1bsdy8jc4g8wqr6hz4ka2pix8h0-phrasendrescher-1.2.2b/bin
patching script interpreter paths in /nix/store/5fbvm1bsdy8jc4g8wqr6hz4ka2pix8h0-phrasendrescher-1.2.2b
/nix/store/5fbvm1bsdy8jc4g8wqr6hz4ka2pix8h0-phrasendrescher-1.2.2b
```
