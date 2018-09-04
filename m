From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Monero updates
Date: Tue, 04 Sep 2018 13:24:06 +0000
Message-ID: <46033.c418365435@nixpkgs.nixlore.dev>
In-Reply-To: <46033@nixpkgs.nixlore.dev>
References: <46033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46033#issuecomment-418365435
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46033&attempt_id=968daeef-d469-4ce2-b452-9f4e86b2e2e6)

Attempted: monero, monero-gui

Partial log (click to expand)
```
shrinking /nix/store/vy1alrbmg1s248ffqkhy4xjc29gq1ycb-monero-gui-0.12.3.0/bin/monero-wallet-gui
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vy1alrbmg1s248ffqkhy4xjc29gq1ycb-monero-gui-0.12.3.0/bin
patching script interpreter paths in /nix/store/vy1alrbmg1s248ffqkhy4xjc29gq1ycb-monero-gui-0.12.3.0
checking for references to /build in /nix/store/vy1alrbmg1s248ffqkhy4xjc29gq1ycb-monero-gui-0.12.3.0...
postPatchMkspecs
postPatchMkspecs
postPatchMkspecs
/nix/store/kb5g4z4hk2a3ypzvk75zyr5ark8yf938-monero-0.12.3.0
/nix/store/vy1alrbmg1s248ffqkhy4xjc29gq1ycb-monero-gui-0.12.3.0
```
