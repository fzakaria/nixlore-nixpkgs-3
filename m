From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.{system,localSystem,crossSystem} *values* are useless
Date: Mon, 05 Nov 2018 21:18:21 +0000
Message-ID: <49765.c436038518@nixpkgs.nixlore.dev>
In-Reply-To: <49765@nixpkgs.nixlore.dev>
References: <49765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49765#issuecomment-436038518
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You have to use the final "pkgs" - not config.nipkgs.pkgs though.

Oh, ok. Well that would be great to use `pkgs` everywhere and fix remove `system` from https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/eval-config.nix#L11-L12
