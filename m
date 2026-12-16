From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] musivault: init at 1.16.2 with NixOS module
Date: Wed, 16 Dec 2026 22:38:34 +0000
Message-ID: <523085.rc4954316030@nixpkgs.nixlore.dev>
In-Reply-To: <523085.patch.19cbc32acbc4@nixpkgs.nixlore.dev>
References: <523085@nixpkgs.nixlore.dev> <523085.patch.19cbc32acbc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523085#discussion_r4954316030
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/musivault/backend.nix b/pkgs/by-name/mu/musivault/backend.nix
> @@ -0,0 +1,46 @@
> +{
> +  buildNpmPackage,
> +  nodejs_24,

Is it necessary to pin this?
