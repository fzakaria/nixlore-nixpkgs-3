From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fastpair: init at 2016-07-05
Date: Wed, 18 Jul 2018 08:06:59 +0000
Message-ID: <43722.rc203285848@nixpkgs.nixlore.dev>
In-Reply-To: <43722.patch.209a6f768b00@nixpkgs.nixlore.dev>
References: <43722@nixpkgs.nixlore.dev> <43722.patch.209a6f768b00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43722#discussion_r203285848
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastpair/default.nix b/pkgs/development/python-modules/fastpair/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  propagatedBuildInputs = [
> +    scipy
> +  ];
> +
> +  checkPhase = ''
> +    py.test fastpair
> +  '';
> +}

meta is missing, including maintainership
