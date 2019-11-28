From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akira-unstable: init at 2019-10-12
Date: Thu, 28 Nov 2019 16:06:12 +0000
Message-ID: <74332.rc351857899@nixpkgs.nixlore.dev>
In-Reply-To: <74332@nixpkgs.nixlore.dev>
References: <74332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74332#discussion_r351857899
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/akira/unstable.nix b/pkgs/applications/graphics/akira/unstable.nix
> @@ -0,0 +1,76 @@
> [...]
> +, libgee
> +, libxml2 }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "akira-unstable";
> +  version = "2019-10-12";
> +
> +  repoName = "Akira";

oh sorry, I actually didn't mean to suggest this. It just happened to be in that particular expression.
