From: "svenkeidel" <svenkeidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cataclysm-dda: 0.D -> 0.E
Date: Mon, 06 Apr 2020 07:06:01 +0000
Message-ID: <84261.c609604399@nixpkgs.nixlore.dev>
In-Reply-To: <84261@nixpkgs.nixlore.dev>
References: <84261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84261#issuecomment-609604399
X-GitHub-Login: svenkeidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packaging the game without a proper tileset only confuses users. I had to spent some time myself figuring out where the chesthole tileset went. At least we should make it easier to add back a  tileset. However, downloading the tileset and manually adding it to your user directory is cumbersome and errorprone. This is it is not the _nix_ way.

@mnacamura, I like your nix package that manages cataclysm mods. Any chance you can integrate this into nixpkgs? With this functionality we can make it much easier for nix users to add a proper tileset and other mods.
