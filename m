From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using python.withPackages with nixpkgs-overlays does not work
Date: Tue, 28 Nov 2017 18:12:27 +0000
Message-ID: <26487.c347613325@nixpkgs.nixlore.dev>
In-Reply-To: <26487@nixpkgs.nixlore.dev>
References: <26487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26487#issuecomment-347613325
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh: After using this for a while, I'm finally convinced that this is somehow not picked up by all tools.
Using `nix-env -qaP` or `nix search`, none of the python Packages show up. However all other derivations show up in the search just fine.
Would you know how this can be fixed?
