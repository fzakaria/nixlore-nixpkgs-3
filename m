From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semver-tool: init at 2.1.0
Date: Sun, 31 Mar 2019 19:11:38 +0000
Message-ID: <58581.rc270680213@nixpkgs.nixlore.dev>
In-Reply-To: <58581.rc270646623@nixpkgs.nixlore.dev>
References: <58581@nixpkgs.nixlore.dev> <58581.rc270646623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58581#discussion_r270680213
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/semver-tool/default.nix b/pkgs/development/tools/misc/semver-tool/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = "semver-tool";
> +    rev = version;
> +    sha256 = "0lpwsa86qb5w6vbnsn892nb3qpxxx9ifxch8pw3ahzx2dqhdgnrr";
> +  };
> +
> +  buildPhase = "true"; # otherwise we try to 'make' which fails.
> +
> +  installPhase = ''

Yep that is what happened https://github.com/NixOS/nixpkgs/pull/51004/commits/240e5c3c1f54f5f84a759298e390b1a51eaad72c
