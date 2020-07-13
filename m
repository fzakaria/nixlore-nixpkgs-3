From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcstar: init at 1.7.2 + perl package dependencies
Date: Mon, 13 Jul 2020 22:42:31 +0000
Message-ID: <83021.rc453988604@nixpkgs.nixlore.dev>
In-Reply-To: <83021.patch.e672a6511276@nixpkgs.nixlore.dev>
References: <83021@nixpkgs.nixlore.dev> <83021.patch.e672a6511276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83021#discussion_r453988604
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gcstar/default.nix b/pkgs/applications/misc/gcstar/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    OggVorbisHeaderPurePerl
> +    Pango
> +    XMLSimple
> +    XMLParser
> +  ]);
> +
> +  nativeBuildInputs = [ wrapGAppsHook ];
> +  propagatedBuildInputs = perlDeps;

Do they need to be propagated?
