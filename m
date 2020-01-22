From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] package etesync-dav
Date: Wed, 22 Jan 2020 01:33:36 +0000
Message-ID: <76886.rc369331897@nixpkgs.nixlore.dev>
In-Reply-To: <76886.rc362889492@nixpkgs.nixlore.dev>
References: <76886@nixpkgs.nixlore.dev> <76886.rc362889492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76886#discussion_r369331897
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/etesync-dav/default.nix b/pkgs/applications/misc/etesync-dav/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +      pytest
> +    ];
> +
> +    checkPhase = ''
> +      pytest tests/test_collections.py
> +      pytest tests/test_crypto.py
> +    '';
> +  };

I just pulled it out into its own package :)
