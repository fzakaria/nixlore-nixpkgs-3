From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tome2: init at 2.4
Date: Sat, 31 Aug 2019 12:10:46 +0000
Message-ID: <65438.rc319722032@nixpkgs.nixlore.dev>
In-Reply-To: <65438.patch.d3f6aef265a3@nixpkgs.nixlore.dev>
References: <65438@nixpkgs.nixlore.dev> <65438.patch.d3f6aef265a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65438#discussion_r319722032
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/tome2/default.nix b/pkgs/games/tome2/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    terminal = "False";
> +    comment = description;
> +    type = "Application";
> +    categories = "Game;RolePlaying;";
> +    genericName = pname;
> +  };
> +
> +in stdenv.mkDerivation rec {

It doesn't appear that `rec` is actually needed here, though I could be missing something.
