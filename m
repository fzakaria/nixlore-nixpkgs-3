From: "garrett-hopper" <garrett-hopper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs doesn't follow Xresources settings on nixos-unstable
Date: Thu, 13 Aug 2020 20:44:43 +0000
Message-ID: <28221.c673701307@nixpkgs.nixlore.dev>
In-Reply-To: <28221@nixpkgs.nixlore.dev>
References: <28221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28221#issuecomment-673701307
X-GitHub-Login: garrett-hopper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just run into this when switching to the `emacsGcc` version of [emacs-overlay](https://github.com/nix-community/emacs-overlay). I also had to update some stuff for my window manager since the `WM_CLASS` changed from `emacs` to `WM_CLASS(STRING) = "-emacs-28-0-50-wrapped_", ".emacs-28.0.50-wrapped_"`. Could `.Xresources` loading be changed by emacs being wrapped somehow?
