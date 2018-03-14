From: "mbode" <mbode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doitlive: init at 3.0.3
Date: Wed, 14 Mar 2018 18:32:46 +0000
Message-ID: <34361.rc174566088@nixpkgs.nixlore.dev>
In-Reply-To: <34361.rc174442321@nixpkgs.nixlore.dev>
References: <34361@nixpkgs.nixlore.dev> <34361.rc174442321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34361#discussion_r174566088
X-GitHub-Login: mbode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/doitlive/default.nix b/pkgs/tools/misc/doitlive/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "sloria";
> +    repo = "doitlive";
> +    rev = "${version}";
> +    sha256 = "1y1v7f64fhykm7p9yp1ymx1gj6s8qzcq6ygyf3fzwrvw2jjf3n93";
> +  };
> +
> +  propagatedBuildInputs = with python3Packages; [ pkgs.which click ];

Removed it
