From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] assaultcube: init at official master branch , rev = "9f537b0876a39d7686e773040469fbb1417de18b"
Date: Mon, 05 Feb 2018 12:57:28 +0000
Message-ID: <34623.rc165964156@nixpkgs.nixlore.dev>
In-Reply-To: <34623.patch.6eee29004195@nixpkgs.nixlore.dev>
References: <34623@nixpkgs.nixlore.dev> <34623.patch.6eee29004195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34623#discussion_r165964156
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/assaultcube/default.nix b/pkgs/games/assaultcube/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +  };
> +
> +  #sadless , fetchgit seems to refetch all stuff when man switch branch .
> +  src = fetchgit {
> +    url = "https://github.com/assaultcube/AC.git";
> +    rev = "9f537b0876a39d7686e773040469fbb1417de18b";
> +    branchName = "${branch}";
> +    #sha256 = "";

Needs a hash!
