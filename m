From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Impossible to easily upgrade NixOS from <=17.09 to 18.09
Date: Sat, 08 Sep 2018 19:08:32 +0000
Message-ID: <46387.c419666085@nixpkgs.nixlore.dev>
In-Reply-To: <46387@nixpkgs.nixlore.dev>
References: <46387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46387#issuecomment-419666085
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't `nixos-rebuild` build nix first and use that to evaluate/build the rest of the system for this exact reason?

EDIT:
- https://github.com/NixOS/nixpkgs/blob/b58a230c60c31effd8eac43cb3a88d172ee19b71/nixos/modules/installer/tools/nixos-rebuild.sh#L221-L228
- https://github.com/NixOS/nixpkgs/blob/b58a230c60c31effd8eac43cb3a88d172ee19b71/nixos/modules/installer/tools/nix-fallback-paths.nix
