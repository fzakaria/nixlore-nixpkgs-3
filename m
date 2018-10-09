From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: suggest poolConfig option
Date: Tue, 09 Oct 2018 23:04:30 +0000
Message-ID: <48094.c428382650@nixpkgs.nixlore.dev>
In-Reply-To: <48094@nixpkgs.nixlore.dev>
References: <48094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48094#issuecomment-428382650
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that you can use `services.phpfpm.pools.nextcloud.extraConfig` like this: https://github.com/eqyiel/dotfiles/blob/dff548627e65fd06a318de4d38f892768eaec1b0/nix/.config/nixpkgs/nixops/realms/maher.fyi/config/nextcloud.nix#L65-L68

I can see how it might be useful to override the default completely though.
