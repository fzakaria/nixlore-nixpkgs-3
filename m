From: "melsigl" <melsigl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.phik: init at 0.9.8
Date: Thu, 17 Oct 2019 20:36:42 +0000
Message-ID: <71248.rc336214480@nixpkgs.nixlore.dev>
In-Reply-To: <71248.rc335748613@nixpkgs.nixlore.dev>
References: <71248@nixpkgs.nixlore.dev> <71248.rc335748613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71248#discussion_r336214480
X-GitHub-Login: melsigl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/phik/default.nix b/pkgs/development/python-modules/phik/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    nbconvert
> +    pytest-pylint
> +    numba
> +    pandas
> +    matplotlib
> +  ];
> +
> +  # specify unpackPhase here to fix error when trying to unpack wheel file

Thank you @acairncross for checking as well. I know understand what you mean by adding `format = "wheel". Completely missed that part there. Silly me. Of course it works now. :)
Should I squash everything into one single commit?
