From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-secrets: install manpage
Date: Thu, 29 Nov 2018 15:36:56 +0000
Message-ID: <51228.rc237536976@nixpkgs.nixlore.dev>
In-Reply-To: <51228.patch.7476972553dd@nixpkgs.nixlore.dev>
References: <51228@nixpkgs.nixlore.dev> <51228.patch.7476972553dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51228#discussion_r237536976
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-secrets/default.nix b/pkgs/applications/version-management/git-and-tools/git-secrets/default.nix
> @@ -1,40 +1,32 @@
> [...]
> -in stdenv.mkDerivation {
> -  name = "${repo}-${version}";
>  
>    src = fetchFromGitHub {
> -    inherit repo;
> -    owner = "awslabs";
> -    rev = "${version}";
> +    owner  = "awslabs";

Please don't align these in this manner.
