From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nginx: if root is in Nix store, use path's hash as ETag
Date: Thu, 18 Apr 2019 08:23:22 +0000
Message-ID: <48337.c484404114@nixpkgs.nixlore.dev>
In-Reply-To: <48337@nixpkgs.nixlore.dev>
References: <48337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48337#issuecomment-484404114
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar: Instead of hardcoding the Nix store directory, it's now looked up from the builder environment.

@yegortimoshenko: I've hijacked your patch by only changing the hunks necessary for the changes, please ack if you're okay with that.

@GrahamcOfBorg test nginx

So from my point of view, this should be ready to be merged after the ack from Yegor :smiley:
