From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.poetry: Inherit package from top-level
Date: Mon, 13 Jan 2020 16:02:54 +0000
Message-ID: <77629.c573736821@nixpkgs.nixlore.dev>
In-Reply-To: <77629@nixpkgs.nixlore.dev>
References: <77629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77629#issuecomment-573736821
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I just added this to my PR description:
> I'm a bit skeptical of this PR myself as it mixes pythonPackages derivations and poetry2nix derivations.
OTOH the upstream officially sanctioned way of installing poetry is this method which the poetry2nix package mimics very closely so I think that this will be preferred.
