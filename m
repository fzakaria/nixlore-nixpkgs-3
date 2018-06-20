From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Cryptsetup: 2.0.2 -> 2.0.3. Also, add upstream libressl-2.7 patch.
Date: Wed, 20 Jun 2018 13:41:20 +0000
Message-ID: <42200.c398752334@nixpkgs.nixlore.dev>
In-Reply-To: <42200@nixpkgs.nixlore.dev>
References: <42200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42200#issuecomment-398752334
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42200&attempt_id=2301b432-6c71-438a-b11e-fc0553066034)

Attempted: cryptsetup

Partial log (click to expand)
```
shrinking /nix/store/y1f3wvipdh9ic0x0c9dkbbqsgaxa0g28-cryptsetup-2.0.3/sbin/veritysetup
shrinking /nix/store/y1f3wvipdh9ic0x0c9dkbbqsgaxa0g28-cryptsetup-2.0.3/sbin/cryptsetup
shrinking /nix/store/y1f3wvipdh9ic0x0c9dkbbqsgaxa0g28-cryptsetup-2.0.3/lib/libcryptsetup.so.12.3.0
gzipping man pages under /nix/store/y1f3wvipdh9ic0x0c9dkbbqsgaxa0g28-cryptsetup-2.0.3/share/man/
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y1f3wvipdh9ic0x0c9dkbbqsgaxa0g28-cryptsetup-2.0.3/lib  /nix/store/y1f3wvipdh9ic0x0c9dkbbqsgaxa0g28-cryptsetup-2.0.3/sbin
patching script interpreter paths in /nix/store/y1f3wvipdh9ic0x0c9dkbbqsgaxa0g28-cryptsetup-2.0.3
checking for references to /build in /nix/store/y1f3wvipdh9ic0x0c9dkbbqsgaxa0g28-cryptsetup-2.0.3...
moving /nix/store/y1f3wvipdh9ic0x0c9dkbbqsgaxa0g28-cryptsetup-2.0.3/sbin/* to /nix/store/y1f3wvipdh9ic0x0c9dkbbqsgaxa0g28-cryptsetup-2.0.3/bin
/nix/store/y1f3wvipdh9ic0x0c9dkbbqsgaxa0g28-cryptsetup-2.0.3
```
