From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update Monero for upcoming hard fork (backports #48301)
Date: Thu, 18 Oct 2018 02:47:48 +0000
Message-ID: <48636.c430856868@nixpkgs.nixlore.dev>
In-Reply-To: <48636@nixpkgs.nixlore.dev>
References: <48636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48636#issuecomment-430856868
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48636&attempt_id=18d96db6-76db-4074-937b-d22484cd8e15)

Attempted: monero-gui, xmr-stak

Partial log (click to expand)
```
shrinking /nix/store/dz7378h35cm3ix4vd7pdp09xg3x6wwy6-monero-gui-0.13.0.3/bin/monero-wallet-gui
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dz7378h35cm3ix4vd7pdp09xg3x6wwy6-monero-gui-0.13.0.3/bin
patching script interpreter paths in /nix/store/dz7378h35cm3ix4vd7pdp09xg3x6wwy6-monero-gui-0.13.0.3
checking for references to /build in /nix/store/dz7378h35cm3ix4vd7pdp09xg3x6wwy6-monero-gui-0.13.0.3...
postPatchMkspecs
postPatchMkspecs
postPatchMkspecs
/nix/store/dz7378h35cm3ix4vd7pdp09xg3x6wwy6-monero-gui-0.13.0.3
/nix/store/j3df9zqp16fs83ynwk87338f44d32hn8-xmr-stak-2.5.0
```
