From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docopt.cpp: init at 0.6.2
Date: Thu, 02 Mar 2017 21:51:16 +0000
Message-ID: <23400.rc104038869@nixpkgs.nixlore.dev>
In-Reply-To: <23400.patch.ed7a1ac30273@nixpkgs.nixlore.dev>
References: <23400@nixpkgs.nixlore.dev> <23400.patch.ed7a1ac30273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23400#discussion_r104038869
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/docopt_cpp/default.nix b/pkgs/development/libraries/docopt_cpp/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "docopt";
> +    repo = "docopt.cpp";
> +    rev = "v${version}";
> +    sha256 = "1rgkc8nsc2zz2lkyai0y68vrd6i6kbq63hm3vdza7ab6ghq0n1dd";
> +  };
> +

cmake should be in nativeBuildInputs
