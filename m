From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cataclysm-dda: 0.D -> 0.E
Date: Mon, 20 Apr 2020 12:06:12 +0000
Message-ID: <84261.c616509669@nixpkgs.nixlore.dev>
In-Reply-To: <84261@nixpkgs.nixlore.dev>
References: <84261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84261#issuecomment-616509669
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @mnacamura, amazing work! This plugin architecture drastically improves the user friendliness of the game on nix.
> 
> I just tested it with `nix-build -E 'with import ~/nixpkgs/ {}; pkgs.cataclysm-dda.withMods (mods: with mods; [ tileset.UndeadPeople ])` and it works perfectly. **Edit:** also works for `cataclysm-dda-git`.
> 
> Just one more thing. Could you please add the instructions of your previous message as documentation to the `games/cataclysm-dda/default.nix` file? This way users can learn how to use this plugin architecture.

I'd recommend somehow adding that as documentation into the nixpkgs manual.
