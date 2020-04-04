From: "catern" <catern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cataclysm-dda: 0.D -> 0.E
Date: Sat, 04 Apr 2020 18:41:33 +0000
Message-ID: <84261.c609071853@nixpkgs.nixlore.dev>
In-Reply-To: <84261@nixpkgs.nixlore.dev>
References: <84261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84261#issuecomment-609071853
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Incidentally, this release removed the most popular and complete tileset due to redistribution/licensing issues; it's now distributed separately at https://discourse.cataclysmdda.org/t/32x32-msx-dead-people-tileset/18775 . It would be a good project for someone to add a package for that tileset, and a plugin interface for the cataclysm-dda package so that the tileset can be added in. (tilesets, as far as I know, have to be directly in the cataclysm-dda data directory, which is in the Nix store, hence the need for a package plugin interface)
