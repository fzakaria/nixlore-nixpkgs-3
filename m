From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] various: modernize
Date: Wed, 23 Dec 2026 15:32:13 +0000
Message-ID: <605373.rc5034729811@nixpkgs.nixlore.dev>
In-Reply-To: <605373.patch.e411475bcb15@nixpkgs.nixlore.dev>
References: <605373@nixpkgs.nixlore.dev> <605373.patch.e411475bcb15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605373#discussion_r5034729811
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223153213.iWRwwPSzpTiZMUXVuuGXkxviCl0LbYOhCYzd1tLwZ50@z>

> diff --git a/pkgs/by-name/va/varscan/package.nix b/pkgs/by-name/va/varscan/package.nix
> @@ -38,7 +45,7 @@ stdenv.mkDerivation rec {
>      homepage = "https://github.com/dkoboldt/varscan";
>      sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
>      maintainers = with lib.maintainers; [ jbedo ];
> +    mainProgram = "varscan";

Do we need this if the executable has the same name as the package?
