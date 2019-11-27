From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No colour in alacritty when installed via `configuration.nix`
Date: Wed, 27 Nov 2019 07:05:15 +0000
Message-ID: <71300.c558959338@nixpkgs.nixlore.dev>
In-Reply-To: <71300@nixpkgs.nixlore.dev>
References: <71300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71300#issuecomment-558959338
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By "installing in `configuration.nix`", you mean adding `pkgs.alacritty` to `environment.systemPackages`? Also, what version of alacritty do you have installed? (preferably specify both the `configuration.nix` and `nix-env`-provided versions)
