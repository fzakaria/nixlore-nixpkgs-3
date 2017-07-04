From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbot: 0.9.7 -> 0.9.9.post2
Date: Tue, 04 Jul 2017 07:09:59 +0000
Message-ID: <27094.rc125402255@nixpkgs.nixlore.dev>
In-Reply-To: <27094.r47786833@nixpkgs.nixlore.dev>
References: <27094@nixpkgs.nixlore.dev> <27094.r47786833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27094#discussion_r125402255
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pympler/default.nix b/pkgs/development/python-modules/pympler/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  version = "0.4.3";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0mhyxqlkha98y8mi5zqcjg23r30mgdjdzs05lghbmqfdyvzjh1a3";
> +  };
> +
> +  doCheck = !stdenv.isDarwin;

Why not on Darwin? Leave a comment.
