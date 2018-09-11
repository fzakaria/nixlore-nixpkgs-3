From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] headphones: init at 0.5.19
Date: Tue, 11 Sep 2018 22:05:46 +0000
Message-ID: <46514.rc216838603@nixpkgs.nixlore.dev>
In-Reply-To: <46514.patch.8d1ad4317c9a@nixpkgs.nixlore.dev>
References: <46514@nixpkgs.nixlore.dev> <46514.patch.8d1ad4317c9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46514#discussion_r216838603
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/headphones/default.nix b/pkgs/servers/headphones/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  dontBuild = true;
> +  doCheck = false;
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +  buildInputs = [ python2 ];
> +
> +  installPhase = ''

Could you also remove the files that wouldn't be useful and nix and stuff like the `README.md`?
