From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add various Music Information Retrieval python libraries
Date: Wed, 18 Mar 2020 23:23:45 +0000
Message-ID: <82892.rc394694631@nixpkgs.nixlore.dev>
In-Reply-To: <82892.patch.7609a911ce12@nixpkgs.nixlore.dev>
References: <82892@nixpkgs.nixlore.dev> <82892.patch.7609a911ce12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82892#discussion_r394694631
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3275,6 +3275,14 @@ in {
> [...]
> +  mirdata = callPackage ../development/python-modules/mirdata { };
> +
> +  mir_eval = callPackage ../development/python-modules/mir_eval { };
> +
> +  jams = callPackage ../development/python-modules/jams { };
> +
> +  music21 = callPackage ../development/python-modules/music21 { };
> +

please attempt to sort these amongst the other packages
