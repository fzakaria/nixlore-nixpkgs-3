From: "acairncross" <acairncross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.phik: init at 0.9.8
Date: Thu, 17 Oct 2019 20:43:25 +0000
Message-ID: <71248.rc336217373@nixpkgs.nixlore.dev>
In-Reply-To: <71248.rc335748613@nixpkgs.nixlore.dev>
References: <71248@nixpkgs.nixlore.dev> <71248.rc335748613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71248#discussion_r336217373
X-GitHub-Login: acairncross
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

No problem!

I don't think it's strictly necessary, but yes I would have thought it would be better to squash them.
