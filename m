From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No colour in alacritty when installed via `configuration.nix`
Date: Wed, 27 Nov 2019 16:04:08 +0000
Message-ID: <71300.c559149830@nixpkgs.nixlore.dev>
In-Reply-To: <71300@nixpkgs.nixlore.dev>
References: <71300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71300#issuecomment-559149830
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I see your point, thanks.

Seems to be set in [nixos/modules/config/terminfo.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/terminfo.nix). Maybe @worldofpeace can help?

---

Also, related PR to [neovim/unibilium](https://github.com/neovim/unibilium) that caused this issue: https://github.com/neovim/unibilium/pull/12
