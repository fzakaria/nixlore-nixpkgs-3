From: "tomhesse" <tomhesse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] musivault: init at 1.16.2; nixos/musivault: init module
Date: Thu, 17 Dec 2026 16:15:25 +0000
Message-ID: <523085.rc4965201355@nixpkgs.nixlore.dev>
In-Reply-To: <523085.rc4954316030@nixpkgs.nixlore.dev>
References: <523085@nixpkgs.nixlore.dev> <523085.rc4954316030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523085#discussion_r4965201355
X-GitHub-Login: tomhesse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/musivault/backend.nix b/pkgs/by-name/mu/musivault/backend.nix
> @@ -0,0 +1,46 @@
> +{
> +  buildNpmPackage,
> +  nodejs_24,

Not needed, nodejs is 24 already (upstream uses 20, which is EOL). Dropped the pin everywhere.
