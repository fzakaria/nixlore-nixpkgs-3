From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: XFCE is slow and missing icons in current unstable channel
Date: Wed, 01 Jun 2016 21:45:00 +0000
Message-ID: <15174.c223134468@nixpkgs.nixlore.dev>
In-Reply-To: <15174@nixpkgs.nixlore.dev>
References: <15174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15174#issuecomment-223134468
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Full screenshot](https://i.imgur.com/S0BeCl7.png). Notice taffybar as panel and xmonad as window manager, but otherwise it's managed by `xfce4-session`. Also there is a fallback icon instead of a proper "lock channels" one in pavucontrol but it doesn't seem related to this issue (was like this from the beginning of times I think).

[My configuration, desktop-specific part](https://github.com/abbradar/dotfiles/blob/master/nixos-book/configuration.nix)
[My configuration, common part](https://github.com/abbradar/dotfiles/blob/master/configuration-common.nix)
