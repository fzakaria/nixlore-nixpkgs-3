From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx not detecting the fcitx-anthy plugin
Date: Tue, 21 Oct 2014 04:43:02 +0000
Message-ID: <4550.c59878186@nixpkgs.nixlore.dev>
In-Reply-To: <4550@nixpkgs.nixlore.dev>
References: <4550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4550#issuecomment-59878186
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in nix,  every profile is a dir contains all packages symbolic linked in.
when you run `nix-env -i fcitx fcitx-anthy`, 
your `$HOME/.nix-profile` is a dir contains both fcitx and fcitx-anthy.

yes, make a fcitx wrapper with addons will be great.
