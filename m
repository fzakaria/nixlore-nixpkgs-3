From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why does `nix.proxy` does not also export a basic `no_proxy` env variable?
Date: Tue, 18 Nov 2014 09:26:21 +0000
Message-ID: <5021.c63442718@nixpkgs.nixlore.dev>
In-Reply-To: <5021@nixpkgs.nixlore.dev>
References: <5021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5021#issuecomment-63442718
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix.proxy` could default to the value of `networking.proxy`. Or we could just deprecate `nix.proxy` (via `nixos/modules/rename.nix`), I'm not sure if there is a use case for a separate option...
