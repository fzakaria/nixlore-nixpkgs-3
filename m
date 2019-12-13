From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin: install desktop file and pixmaps
Date: Fri, 13 Dec 2019 14:26:39 +0000
Message-ID: <72418.c565459783@nixpkgs.nixlore.dev>
In-Reply-To: <72418@nixpkgs.nixlore.dev>
References: <72418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72418#issuecomment-565459783
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't since conditional with `doCheck` uses it here: https://github.com/NixOS/nixpkgs/blob/ad9b68ca0403a804e3acab7b42561e78794cc07a/pkgs/applications/blockchains/bitcoin.nix#L47 Since it's no-op I can remove it or refactor in `let` block, but just keeping `rec` was easiest, what do you prefer?
