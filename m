From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-plover: 3.0.0 -> 3.1.0
Date: Mon, 14 Nov 2016 20:18:46 +0000
Message-ID: <20337.c260450042@nixpkgs.nixlore.dev>
In-Reply-To: <20337@nixpkgs.nixlore.dev>
References: <20337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20337#issuecomment-260450042
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 postPatch is still needed (still fails without it), and @FRidh should I make a different PR for moving it out of python-packages.nix (because this upgrades as well)?
