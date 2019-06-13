From: "pasunboneleve" <pasunboneleve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] pythonPackages.pytest-watch: init at 4.2.0
Date: Thu, 13 Jun 2019 22:39:45 +0000
Message-ID: <63007.rc293603315@nixpkgs.nixlore.dev>
In-Reply-To: <63007.rc293528484@nixpkgs.nixlore.dev>
References: <63007@nixpkgs.nixlore.dev> <63007.rc293528484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63007#discussion_r293603315
X-GitHub-Login: pasunboneleve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-testmon/default.nix b/pkgs/development/python-modules/pytest-testmon/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    sha256 = "df00594e55f8f8f826e0e345dc23863ebac066eb749f8229c515a0373669c5bb";
> +  };
> +
> +  buildInputs = with pythonPackages; [ pytest coverage ];
> +  checkPhase = ''
> +    pytest test
> +  '';
> +  doCheck = false;

Thank you for your help! I'm very grateful.
