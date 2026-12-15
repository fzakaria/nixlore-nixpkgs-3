From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lume: init at 0.11.0
Date: Tue, 15 Dec 2026 13:33:27 +0000
Message-ID: <602366.rc4930212005@nixpkgs.nixlore.dev>
In-Reply-To: <602366.rc4929809602@nixpkgs.nixlore.dev>
References: <602366@nixpkgs.nixlore.dev> <602366.rc4929809602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602366#discussion_r4930212005
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lume/package.nix b/pkgs/by-name/lu/lume/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  lib,
> +  stdenvNoCC,
> +  fetchurl,
> +  makeWrapper,
> +  nix-update-script,
> +}:
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {

Thanks 👍
