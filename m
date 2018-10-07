From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] howl: init at 0.5.3
Date: Sun, 07 Oct 2018 20:32:03 +0000
Message-ID: <47979.rc223226780@nixpkgs.nixlore.dev>
In-Reply-To: <47979.rc223193524@nixpkgs.nixlore.dev>
References: <47979@nixpkgs.nixlore.dev> <47979.rc223193524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47979#discussion_r223226780
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/howl/default.nix b/pkgs/applications/editors/howl/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +with stdenv.lib;
> +
> +stdenv.mkDerivation rec {
> +  name = "howl-${version}";
> +  version = "0.5.3";
> +
> +  src = fetchurl {

I added it but GitHub doesn't show it on the PR page: https://github.com/NixOS/nixpkgs/blob/424c0009519287cc16f048888e35a5fe4e825640/pkgs/applications/editors/howl/default.nix#L9
