From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add sphinx_guzzle_theme
Date: Thu, 12 Oct 2017 06:08:16 +0000
Message-ID: <30334.rc144200991@nixpkgs.nixlore.dev>
In-Reply-To: <30334.patch.016664a80cfe@nixpkgs.nixlore.dev>
References: <30334@nixpkgs.nixlore.dev> <30334.patch.016664a80cfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30334#discussion_r144200991
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/guzzle_sphinx_theme/default.nix b/pkgs/development/python-modules/guzzle_sphinx_theme/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    repo = "guzzle_sphinx_theme";
> +    rev = version;
> +    sha256 = "18mgk1rl1345zf9i7nihfw2mr609ylxcksrklyz6m2xbh19bbrja";
> +  };
> +
> +  doCheck = false; # no tests
> +
> +  buildInputs = [ sphinx ];

`propagatedBuildInputs`
