From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Profanity 0.7.0
Date: Tue, 06 Aug 2019 15:23:38 +0000
Message-ID: <66119.rc311125980@nixpkgs.nixlore.dev>
In-Reply-To: <66119.patch.4640287f3187@nixpkgs.nixlore.dev>
References: <66119@nixpkgs.nixlore.dev> <66119.patch.4640287f3187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66119#discussion_r311125980
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/profanity/default.nix b/pkgs/applications/networking/instant-messengers/profanity/default.nix
> @@ -8,25 +8,27 @@
> [...]
>  stdenv.mkDerivation rec {
>    name = "profanity-${version}";
> -  version = "0.6.0";
> +  version = "0.7.0";
>  
>    src = fetchFromGitHub {
> -    owner = "boothj5";
> +    owner = "profanity-im";

Please explain why this change can be trusted, preferably citing an official source.
