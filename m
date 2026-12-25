From: "gs-101" <gs-101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] any2nix-{api, website}: init
Date: Fri, 25 Dec 2026 22:06:44 +0000
Message-ID: <607358.rc5057362776@nixpkgs.nixlore.dev>
In-Reply-To: <607358.rc5056977833@nixpkgs.nixlore.dev>
References: <607358@nixpkgs.nixlore.dev> <607358.rc5056977833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607358#discussion_r5057362776
X-GitHub-Login: gs-101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/any2nix-api/package.nix b/pkgs/by-name/an/any2nix-api/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  passthru = {
> +    tests = {
> +      inherit (nixosTests) any2nix-api;
> +    };
> +    updateScript = nix-update-script { };
> +  };
> +  meta = {
> +    description = "JSON-based API for translating from different formats to Nix.";

- Solved
- Still thinking about whether to use git-cliff for changelogs
- Solved
