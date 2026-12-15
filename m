From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cartes: init at 3-unstable-2026-12-15
Date: Tue, 15 Dec 2026 19:53:18 +0000
Message-ID: <602816.rc4935813151@nixpkgs.nixlore.dev>
In-Reply-To: <602816.patch.56a37fdd0cb9@nixpkgs.nixlore.dev>
References: <602816@nixpkgs.nixlore.dev> <602816.patch.56a37fdd0cb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602816#discussion_r4935813151
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215195318.MEx6BdcYREEQvxRd1Hw1JtyTimElbxDEOsyF7s45R7k@z>

> diff --git a/pkgs/by-name/ca/cartes/osmand-icons/default.nix b/pkgs/by-name/ca/cartes/osmand-icons/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +in
> +
> +stdenvNoCC.mkDerivation {
> +  name = "cartes-osmand-icons";
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +
> +  src = fetchFromGitea {

Please use `fetchFromCodeberg`.
