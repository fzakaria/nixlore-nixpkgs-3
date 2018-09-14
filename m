From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.mlgmpidl: 1.2.6 -> 1.2.7
Date: Fri, 14 Sep 2018 06:36:08 +0000
Message-ID: <46640.c421246412@nixpkgs.nixlore.dev>
In-Reply-To: <46640@nixpkgs.nixlore.dev>
References: <46640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46640#issuecomment-421246412
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46640&attempt_id=a857085c-4543-4ff9-8edf-23c6dd5e2f39)

Attempted: framac

Partial log (click to expand)
```
builder for '/nix/store/a7br4i8030if6yd6sgfmyjd6qr5q9g8n-ocaml-4.05.0.drv' failed with exit code 2
cannot build derivation '/nix/store/3ccgqgddiy470xi1lah528c4f0dhi4ly-ocaml-findlib-1.8.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/q2zvajjypi0pl87j4g1405x6xa5x6i2a-camlzip-1.07.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/40m6qa264sirywdv2zdg8xh0slhwp929-lablgtk-2.18.5.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/znq3nl5lrxf4xsrjsypjimg7snc1zpq7-ocaml4.05.0-ocplib-simplex-0.3.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/hwy70zm2js7nk2n27lf9jxs4krnhsyfw-zarith-1.7.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/yzjgflkqdaiqcqp9q5igficyx9b9nxxr-ocamlgraph-1.8.8.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/6asxqhbj63la8bvq2hnymmc3q2kjfzlf-alt-ergo-1.30.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/hsas6djlmdg800w0wf4sizmr2yabw7q4-frama-c-20180502.drv': 3 dependencies couldn't be built
error: build of '/nix/store/hsas6djlmdg800w0wf4sizmr2yabw7q4-frama-c-20180502.drv' failed
```
