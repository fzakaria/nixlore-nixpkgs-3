From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin-unlimited: fix build with boost 1.66
Date: Mon, 12 Mar 2018 23:44:06 +0000
Message-ID: <36835.c372498910@nixpkgs.nixlore.dev>
In-Reply-To: <36835@nixpkgs.nixlore.dev>
References: <36835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36835#issuecomment-372498910
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36835&attempt_id=1da62714-9d18-4a75-be7e-9d2431b4f9a8)

Attempted: altcoins.bitcoin-unlimited

Partial log (click to expand)
```
shrinking /nix/store/hdzjsw7p4cf6c41ks2y0r5dvkh5w0r2r-bitcoin-unlimited-1.0.2.0/bin/bitcoin-cli
shrinking /nix/store/hdzjsw7p4cf6c41ks2y0r5dvkh5w0r2r-bitcoin-unlimited-1.0.2.0/bin/bench_bitcoin
shrinking /nix/store/hdzjsw7p4cf6c41ks2y0r5dvkh5w0r2r-bitcoin-unlimited-1.0.2.0/bin/bitcoin-qt
shrinking /nix/store/hdzjsw7p4cf6c41ks2y0r5dvkh5w0r2r-bitcoin-unlimited-1.0.2.0/bin/test_bitcoin
shrinking /nix/store/hdzjsw7p4cf6c41ks2y0r5dvkh5w0r2r-bitcoin-unlimited-1.0.2.0/lib/libbitcoinconsensus.so.0.0.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/hdzjsw7p4cf6c41ks2y0r5dvkh5w0r2r-bitcoin-unlimited-1.0.2.0/lib  /nix/store/hdzjsw7p4cf6c41ks2y0r5dvkh5w0r2r-bitcoin-unlimited-1.0.2.0/bin 
patching script interpreter paths in /nix/store/hdzjsw7p4cf6c41ks2y0r5dvkh5w0r2r-bitcoin-unlimited-1.0.2.0
checking for references to /tmp/nix-build-bitcoin-unlimited-1.0.2.0.drv-0 in /nix/store/hdzjsw7p4cf6c41ks2y0r5dvkh5w0r2r-bitcoin-unlimited-1.0.2.0...
/nix/store/hdzjsw7p4cf6c41ks2y0r5dvkh5w0r2r-bitcoin-unlimited-1.0.2.0
```
