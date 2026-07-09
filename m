From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lappverk: init at 0.1.0
Date: Thu, 09 Jul 2026 17:10:25 +0000
Message-ID: <474975.rc3553462828@nixpkgs.nixlore.dev>
In-Reply-To: <474975.patch.a163facfddef@nixpkgs.nixlore.dev>
References: <474975@nixpkgs.nixlore.dev> <474975.patch.a163facfddef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474975#discussion_r3553462828
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260709171025.2yUy1Ag81YvbI25a0iDqAIdVsQn9tLCXKB5sv9p4sng@z>

> diff --git a/pkgs/by-name/la/lappverk/package.nix b/pkgs/by-name/la/lappverk/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  zlib,
> +  stdenv,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "lappverk";
> +  version = "0.1.0";
> +

```suggestion

  __structuredAttrs = true;
  strictDeps = true;

```
Required for new packages. LGTM otherwise
