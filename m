From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wesnoth-dev: 1.13.13 -> 1.14.0
Date: Mon, 30 Apr 2018 17:54:58 +0000
Message-ID: <39728.c385477505@nixpkgs.nixlore.dev>
In-Reply-To: <39728@nixpkgs.nixlore.dev>
References: <39728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39728#issuecomment-385477505
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39728&attempt_id=4619924f-8c2e-483b-90d9-881490bc6197)

Attempted: wesnoth-dev

Partial log (click to expand)
```
[  7%] mo-update [wesnoth-help-bg]: Creating mo file.
[  7%] mo-update [wesnoth-httt-bg]: Creating mo file.
[  7%] mo-update [wesnoth-l-bg]: Creating mo file.
[  7%] mo-update [wesnoth-lib-bg]: Creating mo file.
[  7%] mo-update [wesnoth-low-bg]: Creating mo file.
[  7%] mo-update [wesnoth-multiplayer-bg]: Creating mo file.
[  7%] mo-update [wesnoth-nr-bg]: Creating mo file.
[  7%] mo-update [wesnoth-sof-bg]: Creating mo file.
building of '/nix/store/r619vb2gz3cpxp85gsdlv57imn3rgnbv-wesnoth-1.14.0.drv' timed out after 3600 seconds
[31;1merror:[0m build of '/nix/store/r619vb2gz3cpxp85gsdlv57imn3rgnbv-wesnoth-1.14.0.drv' failed
```
