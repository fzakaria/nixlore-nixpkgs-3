From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Sun, 27 Jan 2019 14:44:43 +0000
Message-ID: <44086.rc251239957@nixpkgs.nixlore.dev>
In-Reply-To: <44086.rc251041082@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev> <44086.rc251041082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#discussion_r251239957
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless/default.nix b/pkgs/applications/office/paperless/default.nix
> @@ -0,0 +1,160 @@
> [...]
> +      repo = "paperless";
> +      rev = version;
> +      sha256 = "160idy0vwzkb134axkiyj3yf85cgwggz0846w99fb7nckhx7v51m";
> +    };
> +
> +    nativeBuildInputs = [ makeWrapper ];
> +
> +    phases = [ "unpackPhase" "patchPhase" "buildPhase" "checkPhase" ];

Fixed: https://github.com/NixOS/nixpkgs/commit/0dd454109793cea5226c2d0bfd2f9cbd587273e6
