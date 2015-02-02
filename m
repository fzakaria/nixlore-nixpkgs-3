From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xmonad: make a wrapper
Date: Mon, 02 Feb 2015 14:37:54 +0000
Message-ID: <5025.c72467129@nixpkgs.nixlore.dev>
In-Reply-To: <5025@nixpkgs.nixlore.dev>
References: <5025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5025#issuecomment-72467129
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is our deprecation policy with regards to `xmonad`, `taffybar` and such in `haskellPackages`? I have removed old versions from the set altogether, but on the second thought we may want to leave them in case someone uses them with an old set directly (module would use `ng` version anyway).
