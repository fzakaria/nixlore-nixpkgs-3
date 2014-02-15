From: "jameshfisher" <jameshfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "attribute `opam' missing" in configuration.nix
Date: Sat, 15 Feb 2014 15:26:32 +0000
Message-ID: <1749.c35158652@nixpkgs.nixlore.dev>
In-Reply-To: <1749@nixpkgs.nixlore.dev>
References: <1749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1749#issuecomment-35158652
X-GitHub-Login: jameshfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha, that works and makes sense, thanks! So `nixos` in that output is the argument passed to my `configuration.nix`, correct? Is the `pkgs` value in `nixos` the expression in `~/.nix-defexpr`?
