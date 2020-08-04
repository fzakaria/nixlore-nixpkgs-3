From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs: providing ImageMagick support
Date: Tue, 04 Aug 2020 12:25:11 +0000
Message-ID: <70631.c668564417@nixpkgs.nixlore.dev>
In-Reply-To: <70631@nixpkgs.nixlore.dev>
References: <70631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70631#issuecomment-668564417
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@moritzschaefer Does that actually solve the problem for you?

I use EXWM (but [not through the module](https://cs.tvl.fyi/depot@94387dbc25e350b56f3ba1c63145ff2ed4c3f43b/-/blob/users/tazjin/nixos/frog/default.nix#L178-189)) and haven't been able to get [my Emacs](https://cs.tvl.fyi/depot/-/blob/users/tazjin/emacs/default.nix) to reliably build with ImageMagick support at all.
