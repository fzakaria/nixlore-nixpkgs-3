From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Add Crossfire and Deliantra multiplayer RPG servers
Date: Tue, 21 Apr 2020 17:00:34 +0000
Message-ID: <66415.rc412330424@nixpkgs.nixlore.dev>
In-Reply-To: <66415.patch.10005589c301@nixpkgs.nixlore.dev>
References: <66415@nixpkgs.nixlore.dev> <66415.patch.10005589c301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66415#discussion_r412330424
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/blitz/default.nix b/pkgs/development/libraries/blitz/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +  name = "blitz++-1.0.1";
> +  src = fetchurl {
> +    url = "https://github.com/blitzpp/blitz/archive/1.0.1.tar.gz";
> +    sha256 = "1vyw795jxg7d9ac7hlybink0jgkrybjcbzh1gcq69ck4ggqc6bxn";
> +  };
> +
> +  nativeBuildInputs = [ pkgconfig python ];
> +  buildInputs = [ gfortran texinfo ]

I think texinfo also belongs to `nativeBuildInputs`.
