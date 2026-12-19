From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] immich: 3.4.3 -> 4.0.0
Date: Sat, 19 Dec 2026 22:52:13 +0000
Message-ID: <603364.c7876176521@nixpkgs.nixlore.dev>
In-Reply-To: <603364@nixpkgs.nixlore.dev>
References: <603364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603364#issuecomment-7876176521
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219225213.ypyq1zkx-uhsX6XXxrm4wNLoBbkvUOiCwmM8HX1u0xU@z>

> Honestly, I would appreciate Nixpkgs having an optional patch for that and introducing a NixOS option ignoreDBConfig.

@dotlambda Doesn't seem that difficult. I made a patch, I'm testing it and will push soon.

> We may also want to consider including [the futo restic proxy](https://github.com/futo-org/backups) (my package.nix is [here](https://frodux.dev/Frodux/nixos/src/branch/main/packages/futo-restic-proxy/package.nix)) and [their fork of restic](https://github.com/futo-org/restic) itself ([my overlay](https://frodux.dev/Frodux/nixos/src/branch/main/overlays/default.nix#L91-L100)).

@tebriel Perhaps. I think it would be best as a separate PR tho. Feel free to create one.
