From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minc2-simple: init at 2018-12-20
Date: Sat, 05 Jan 2019 18:37:21 +0000
Message-ID: <51094.rc245484967@nixpkgs.nixlore.dev>
In-Reply-To: <51094.rc245475965@nixpkgs.nixlore.dev>
References: <51094@nixpkgs.nixlore.dev> <51094.rc245475965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51094#discussion_r245484967
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/minc2-simple/default.nix b/pkgs/development/python-modules/minc2-simple/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  };
> +
> +  checkInputs = [ pytest minc_tools mni_autoreg ];
> +  propagatedBuildInputs = [ cffi six numpy scipy minc2_simple ];
> +
> +  preConfigure = "cd python";
> +
> +  testPhase = "pytest test";

Removed.
