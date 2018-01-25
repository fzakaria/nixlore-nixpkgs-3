From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim doesn't set $MYVIMRC
Date: Thu, 25 Jan 2018 02:32:49 +0000
Message-ID: <34215.c360341814@nixpkgs.nixlore.dev>
In-Reply-To: <34215@nixpkgs.nixlore.dev>
References: <34215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34215#issuecomment-360341814
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lovek323 Seems like this could be replaced with `makeWrapper --set VIMINIT ...`
https://github.com/NixOS/nixpkgs-channels/blob/nixos-unstable/pkgs/misc/vim-plugins/vim-utils.nix#L319
