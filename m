From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libical: disable parallel check, fix
Date: Tue, 27 Nov 2018 18:08:25 +0000
Message-ID: <51120.c442159586@nixpkgs.nixlore.dev>
In-Reply-To: <51120@nixpkgs.nixlore.dev>
References: <51120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51120#issuecomment-442159586
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51120&attempt_id=2582febf-2d2c-4ebc-801f-81bd2e100135)

Attempted: libical

Partial log (click to expand)
```
cannot build derivation '/nix/store/xl62hf82g1zmfv8w1a61xdbnln2498kr-gobject-introspection-1.56.0.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/ww4ml9mdjc8n6an49d6dp4975fgbqlrs-libGL-1.0.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/likda5m9m4cl1d621js0v58q090pfw9r-libdevil-1.7.8.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/qcn7fpg71ms744vlw7aqf6i9gssh4rr4-pango-1.42.4.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/nbjwlcjzmk59wryiladvqhdh7brqj6xh-python3.7-pygobject-3.26.1.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/ykjs2lrd528jcpv0mzlaqpib7k0mirp2-graphviz-2.40.1.drv': 20 dependencies couldn't be built
cannot build derivation '/nix/store/rdnxpw0dln5kfcnrghczazw6yj50k2v8-python3-3.7.1-env.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/sgjhz73im8dwjv7v3vnfc2h0idb07vsl-vala-0.38.10.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/v0lw3hnbwg08mawbi7mrzj2q51riz7yr-libical-3.0.4.drv': 15 dependencies couldn't be built
error: build of '/nix/store/v0lw3hnbwg08mawbi7mrzj2q51riz7yr-libical-3.0.4.drv' failed
```
