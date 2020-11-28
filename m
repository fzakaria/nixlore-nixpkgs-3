From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] safeclib: init at 08112019
Date: Sat, 28 Nov 2020 23:06:05 +0000
Message-ID: <76451.rc532117053@nixpkgs.nixlore.dev>
In-Reply-To: <76451.patch.e3af18a6cdba@nixpkgs.nixlore.dev>
References: <76451@nixpkgs.nixlore.dev> <76451.patch.e3af18a6cdba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76451#discussion_r532117053
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/safeclib/default.nix b/pkgs/development/libraries/safeclib/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    autoreconfHook
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/rurban/safeclib";
> +    description = "An implementation of the secure C11 Annex K functions";
> +    license = licenses.mit;
> +    maintainers = with stdenv.lib.maintainers; [ ];

Please add yourself as a maintainer.
