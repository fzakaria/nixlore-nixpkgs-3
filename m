From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir: 1.6.4 -> 1.6.5
Date: Wed, 23 May 2018 17:31:59 +0000
Message-ID: <40998.c391433383@nixpkgs.nixlore.dev>
In-Reply-To: <40998@nixpkgs.nixlore.dev>
References: <40998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40998#issuecomment-391433383
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40998&attempt_id=43118aa0-ff98-4368-9d6a-b9b51ad39b9a)

Attempted: elixir

Partial log (click to expand)
```
 ERLC   ../ebin/wxHelpEvent.beam
 ERLC   ../ebin/wxUpdateUIEvent.beam
 ERLC   ../ebin/wxSashEvent.beam
 ERLC   ../ebin/wxGridCellFloatRenderer.beam
 ERLC   ../ebin/wxStaticBoxSizer.beam
 ERLC   ../ebin/wxStaticBitmap.beam
building of '/nix/store/52lbyj1rsbx3dxgx70sp532l62favmps-erlang-19.3.6.6.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/crvqx4dlfg61pgrhk7vj1hj2sh8n7x60-rebar-2.5.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2jnmg2dwmk18d7xmc977n4bn563j8w6z-elixir-1.6.5.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/2jnmg2dwmk18d7xmc977n4bn563j8w6z-elixir-1.6.5.drv' failed
```
