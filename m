From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] atlas: remove
Date: Sun, 11 Nov 2018 02:01:36 +0000
Message-ID: <49776.c437637158@nixpkgs.nixlore.dev>
In-Reply-To: <49776@nixpkgs.nixlore.dev>
References: <49776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49776#issuecomment-437637158
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49776&attempt_id=1fa37d3c-1441-4845-96ff-a76831813da2)

Attempted: colpack, liblapack, scalapack, shogun

Partial log (click to expand)
```
shrinking /nix/store/byylcimd0g2lvg51ks58fn2h11c5mvk4-shogun-6.0.0/share/shogun/examples/libshogun/parameter_set_from_parameters
shrinking /nix/store/byylcimd0g2lvg51ks58fn2h11c5mvk4-shogun-6.0.0/lib/python2.7/site-packages/_modshogun.so
shrinking /nix/store/byylcimd0g2lvg51ks58fn2h11c5mvk4-shogun-6.0.0/lib/libshogun.so.18.0
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/byylcimd0g2lvg51ks58fn2h11c5mvk4-shogun-6.0.0/lib
patching script interpreter paths in /nix/store/byylcimd0g2lvg51ks58fn2h11c5mvk4-shogun-6.0.0
checking for references to /build in /nix/store/byylcimd0g2lvg51ks58fn2h11c5mvk4-shogun-6.0.0...
cannot link '/nix/store/.links/10hani3vqnr0g1ckdaz7lfpg354afd0hcrvbdd5d9d5fn49l8ds0' to '/nix/store/byylcimd0g2lvg51ks58fn2h11c5mvk4-shogun-6.0.0/share/shogun/examples/libshogun/streaming_onlineliblinear_dense': No space left on device
copying path '/nix/store/ydl44v6sxijhrd63xnq9gswkqz52jn0p-scalapack-2.0.2' from 'https://cache.nixos.org'...
warning: unable to download 'https://cache.nixos.org/nar/1f63x497xk4z3l3xg1j1z1hb7nxrhdgijdz6c1xmailc6kk289rn.nar.xz': Error in the HTTP2 framing layer (16); retrying in 255 ms
```
