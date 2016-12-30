From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] update rivet, kakoune, add fastnlo, sherpa, mcgrid
Date: Fri, 30 Dec 2016 19:47:09 +0000
Message-ID: <21528.rc94253477@nixpkgs.nixlore.dev>
In-Reply-To: <21528.patch.8fb6895614e5@nixpkgs.nixlore.dev>
References: <21528@nixpkgs.nixlore.dev> <21528.patch.8fb6895614e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21528#discussion_r94253477
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/sherpa/default.nix b/pkgs/applications/science/physics/sherpa/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  };
> +
> +  buildInputs = [ gfortran sqlite ];
> +
> +  enableParallelBuilding = true;
> +
> +  meta = {
> +    description = "Simulation of High-Energy Reactions of PArticles in lepton-lepton, lepton-photon, photon-photon, lepton-hadron and hadron-hadron collisions";

> PArticles
