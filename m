From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.coordinates: init at 0.4.0
Date: Wed, 08 Jan 2020 20:11:19 +0000
Message-ID: <77335.rc364421785@nixpkgs.nixlore.dev>
In-Reply-To: <77335.patch.71fa74ed98d1@nixpkgs.nixlore.dev>
References: <77335@nixpkgs.nixlore.dev> <77335.patch.71fa74ed98d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77335#discussion_r364421785
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/coordinates/default.nix b/pkgs/development/python-modules/coordinates/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1ynsrymapazhs03p6yxbcdhbq5ygdwdnkzab7jmpp6whhd0kf520";
> +  };
> +
> +  # No tests in PyPi source distribution.
> +  doCheck = false;

I see you've requested these be bundled with the PyPi dist, but possibly consider switching to the GitHub release for now?
