From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] monero-gui: 2018-03-31 -> 0.12.0.0
Date: Tue, 03 Apr 2018 21:03:45 +0000
Message-ID: <38408.c378398585@nixpkgs.nixlore.dev>
In-Reply-To: <38408@nixpkgs.nixlore.dev>
References: <38408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38408#issuecomment-378398585
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38408&attempt_id=745aa6a3-9c95-44ca-963a-75bfd7b324f9)

Attempted: monero-gui

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/qcqg98023xzrzxikrh1aglkir9ikipyp-monero-gui-0.12.0.0
shrinking /nix/store/qcqg98023xzrzxikrh1aglkir9ikipyp-monero-gui-0.12.0.0/bin/monero-wallet-gui
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/qcqg98023xzrzxikrh1aglkir9ikipyp-monero-gui-0.12.0.0/bin
patching script interpreter paths in /nix/store/qcqg98023xzrzxikrh1aglkir9ikipyp-monero-gui-0.12.0.0
checking for references to /tmp/nix-build-monero-gui-0.12.0.0.drv-0 in /nix/store/qcqg98023xzrzxikrh1aglkir9ikipyp-monero-gui-0.12.0.0...
postPatchMkspecs
postPatchMkspecs
postPatchMkspecs
/nix/store/qcqg98023xzrzxikrh1aglkir9ikipyp-monero-gui-0.12.0.0
```
