From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ngt: init at 1.8.4
Date: Mon, 10 Feb 2020 14:07:06 +0000
Message-ID: <79247.rc377082284@nixpkgs.nixlore.dev>
In-Reply-To: <79247.patch.6c3c1f0c0a9b@nixpkgs.nixlore.dev>
References: <79247@nixpkgs.nixlore.dev> <79247.patch.6c3c1f0c0a9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79247#discussion_r377082284
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ngt/default.nix b/pkgs/development/libraries/ngt/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, fetchFromGitHub, cmake }:
> +stdenv.mkDerivation rec {
> +  pname = "NGT";
> +  version = "v1.8.4";
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ ];

Could you remove this line?
