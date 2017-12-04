From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: 2.3.2 -> 2.3.3
Date: Mon, 04 Dec 2017 23:22:14 +0000
Message-ID: <32323.c349140684@nixpkgs.nixlore.dev>
In-Reply-To: <32323@nixpkgs.nixlore.dev>
References: <32323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32323#issuecomment-349140684
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@caugner LGTM, I used to just do this by overriding the package: https://github.com/eqyiel/nixos-config/blob/master/pkgs/overrides.nix#L14-L17

I thought about making this change as well, but I'm not sure how it effects people who don't use Gnome, though I suppose we won't find out until this is merged.
