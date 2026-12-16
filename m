From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zasper: init at 2.3.1
Date: Wed, 16 Dec 2026 15:04:09 +0000
Message-ID: <598685.rc4948030551@nixpkgs.nixlore.dev>
In-Reply-To: <598685.patch.527feca0c4c5@nixpkgs.nixlore.dev>
References: <598685@nixpkgs.nixlore.dev> <598685.patch.527feca0c4c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598685#discussion_r4948030551
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216150409.lkukrjoNFUKnYCw--PvR-U0BJL70JaksXMEYL4rhXKo@z>

> diff --git a/pkgs/by-name/za/zasper/package.nix b/pkgs/by-name/za/zasper/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +  nix-update-script,
> +}:
> +
> +buildGoModule (finalAttrs: {
> +  pname = "zasper";
> +  version = "2.3.1";
> +
> +  __structuredAttrs = true;

please also add `strictDeps = true;`
