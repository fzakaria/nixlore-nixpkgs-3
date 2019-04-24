From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/networking/wg-quick Add wg-quick options support
Date: Wed, 24 Apr 2019 16:23:46 +0000
Message-ID: <53043.c486314785@nixpkgs.nixlore.dev>
In-Reply-To: <53043@nixpkgs.nixlore.dev>
References: <53043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53043#issuecomment-486314785
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd prefer this to use the same option names as in `networking.wireguard`.

Otherwise I think this preferable to `networking.wireguard` for simple setups and should be included for the time being. Most probably this will become obsolete when we switch to networkd by default, but this can easily be deprecated in that case.
