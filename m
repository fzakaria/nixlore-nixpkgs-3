From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Redsocks
Date: Sun, 05 Feb 2017 00:21:17 +0000
Message-ID: <22356.rc99478297@nixpkgs.nixlore.dev>
In-Reply-To: <22356.rc99467628@nixpkgs.nixlore.dev>
References: <22356@nixpkgs.nixlore.dev> <22356.rc99467628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22356#discussion_r99478297
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/redsocks/default.nix b/pkgs/tools/networking/redsocks/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  name = "redsocks-0.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "darkk";
> +    repo = "redsocks";
> +    rev = "release-0.5";

Done, thanks!
