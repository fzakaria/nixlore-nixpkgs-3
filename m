From: "NilsIrl" <NilsIrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No colour in alacritty when installed via `configuration.nix`
Date: Wed, 27 Nov 2019 14:17:03 +0000
Message-ID: <71300.c559105542@nixpkgs.nixlore.dev>
In-Reply-To: <71300@nixpkgs.nixlore.dev>
References: <71300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71300#issuecomment-559105542
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By "installing in `configuration.nix`", you mean adding `pkgs.alacritty` to `environment.systemPackages`?

yes

> Also, what version of alacritty do you have installed? (preferably specify both the `configuration.nix` and `nix-env`-provided versions)

Both are alacritty `0.3.3`

> Strangely enough, when I install alacritty via environment.systemPackages, colours seem to work in vim, but don't work in nvim

This is the problem. I retested, and the colours work in `vim` regardless of the way it is installed so maybe this problem might be specific to `nvim` then.
