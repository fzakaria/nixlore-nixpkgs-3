From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/btsync: remove
Date: Sun, 02 Jun 2019 22:19:50 +0000
Message-ID: <62529.c498070176@nixpkgs.nixlore.dev>
In-Reply-To: <62529@nixpkgs.nixlore.dev>
References: <62529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62529#issuecomment-498070176
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be best to remove the actual package in this pr as well.
Also adding a `trace` to `aliases.nix` with a message as to why it's removed, essentially that they should use the program that now supersedes it.

Can't remember if there's something similar for nixos modules.
