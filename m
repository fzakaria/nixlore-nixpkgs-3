From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefoxPackages.tor-browser*, tor-browser-bundle: remove
Date: Fri, 10 Jan 2020 17:31:25 +0000
Message-ID: <77452.rc365347391@nixpkgs.nixlore.dev>
In-Reply-To: <77452.patch.1efaa03d95ec@nixpkgs.nixlore.dev>
References: <77452@nixpkgs.nixlore.dev> <77452.patch.1efaa03d95ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77452#discussion_r365347391
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/packages.nix b/pkgs/applications/networking/browsers/firefox/packages.nix
> @@ -196,94 +196,8 @@ in {
> [...]
> -      missing-documentation-patch
> -    ];
> -  };
> -
> -  tor-browser = tor-browser-8-5;
> +  tor-browser-7-5 = throw "use pkgs.tor-browser-bundle-bin instead.";
> +  tor-browser-8-5 = throw "use pkgs.tor-browser-bundle-bin instead.";
> +  tor-browser = throw "use pkgs.tor-browser-bundle-bin instead.";

Same type of feedback from https://github.com/NixOS/nixpkgs/pull/77452/files#r365346928 applies here :)
