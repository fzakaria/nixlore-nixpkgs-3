From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Yade: init at 2017.01a
Date: Fri, 16 Jun 2017 22:37:10 +0000
Message-ID: <26651.rc122546180@nixpkgs.nixlore.dev>
In-Reply-To: <26651.patch.09fbc3574391@nixpkgs.nixlore.dev>
References: <26651@nixpkgs.nixlore.dev> <26651.patch.09fbc3574391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26651#discussion_r122546180
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/yade/default.nix b/pkgs/applications/science/physics/yade/default.nix
> @@ -0,0 +1,121 @@
> [...]
> +
> +in
> +
> + {
> +
> +    minieigen = minieigen;
> +
> +    yade = stdenv.mkDerivation rec {

this attribute needs to be referenced somewhere. For example in `./pkgs/top-level/all-packages.nix`.
