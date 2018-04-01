From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix monero-gui build
Date: Sun, 01 Apr 2018 09:13:05 +0000
Message-ID: <38218.c377773674@nixpkgs.nixlore.dev>
In-Reply-To: <38218@nixpkgs.nixlore.dev>
References: <38218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38218#issuecomment-377773674
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38218&attempt_id=aae17b7a-c491-4d65-ad05-13fafe655246)

Attempted: monero, monero-gui

Partial log (click to expand)
```
shrinking /nix/store/3fnlyhggmc4yhyzz6gvsm4fb1njp9cbn-monero-gui-2018-03-31/bin/monero-wallet-gui
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/3fnlyhggmc4yhyzz6gvsm4fb1njp9cbn-monero-gui-2018-03-31/bin
patching script interpreter paths in /nix/store/3fnlyhggmc4yhyzz6gvsm4fb1njp9cbn-monero-gui-2018-03-31
checking for references to /build in /nix/store/3fnlyhggmc4yhyzz6gvsm4fb1njp9cbn-monero-gui-2018-03-31...
postPatchMkspecs
postPatchMkspecs
postPatchMkspecs
/nix/store/i1x32q3s6ny0z2jmglmsmnnylzpzlfcx-monero-0.12.0.0
/nix/store/3fnlyhggmc4yhyzz6gvsm4fb1njp9cbn-monero-gui-2018-03-31
```
