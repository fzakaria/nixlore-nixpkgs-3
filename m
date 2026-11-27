From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] odin4: init at 7.3.1
Date: Fri, 27 Nov 2026 03:29:21 +0000
Message-ID: <593936.rc4715394773@nixpkgs.nixlore.dev>
In-Reply-To: <593936.patch.baebb9e494f3@nixpkgs.nixlore.dev>
References: <593936@nixpkgs.nixlore.dev> <593936.patch.baebb9e494f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593936#discussion_r4715394773
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127032921.IV0_EdI3MtKdmM1lBMEkROBIQKwoKtZX-t-jV6oArl4@z>

> diff --git a/pkgs/by-name/od/odin4/package.nix b/pkgs/by-name/od/odin4/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "odin4";
> +  version = "7.3.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "Llucs";
> +    repo = "odin4";
> +    rev = "v${finalAttrs.version}";

Can you use tag instead of rev
