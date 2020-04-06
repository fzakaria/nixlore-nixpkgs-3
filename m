From: "svenkeidel" <svenkeidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cataclysm-dda: 0.D -> 0.E
Date: Mon, 06 Apr 2020 14:04:03 +0000
Message-ID: <84261.c609815302@nixpkgs.nixlore.dev>
In-Reply-To: <84261@nixpkgs.nixlore.dev>
References: <84261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84261#issuecomment-609815302
X-GitHub-Login: svenkeidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this is a valid concern.

> I am concerned about some (many?) mods are distributed in non Unix-friendly ways; via mega.nz, moddb.com, etc. having no permanent link.

To what mods are you referring to in particular? The MSX tileset is distributed via mega.nz, but also has a github page: https://github.com/SomeDeadGuy/UndeadPeopleTileset. You download projects on github with the `fetchFromGitHub` command provided by nix.

According to [this page](https://cddawiki.chezzo.com/cdda_wiki/index.php?title=Gameplay_Mods) many mods actually do have a permalinks. Furthermore, if a mod does not have a permalink, we can ask the maintainers of the mod nicely if they would consider providing one. A link to a gitub repo would suffice.

We also do not need support all mods under the sun, only the most used ones (like the MSX tileset to start with). If someone wants to play with a mod that is not on our list, they can add it them self and open a PR.

@mnacamura, what do you think?
