From: "emacsomancer" <emacsomancer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gargoyle: 2018.10.06 -> 2019.01.01
Date: Fri, 19 Jun 2020 12:31:45 +0000
Message-ID: <85576.rc442812645@nixpkgs.nixlore.dev>
In-Reply-To: <85576.rc442229889@nixpkgs.nixlore.dev>
References: <85576@nixpkgs.nixlore.dev> <85576.rc442229889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85576#discussion_r442812645
X-GitHub-Login: emacsomancer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gargoyle/default.nix b/pkgs/games/gargoyle/default.nix
> @@ -20,13 +20,13 @@ let
> [...]
> +  name = "gargoyle-2019-01-01";
>  
>    src = fetchFromGitHub {
>      owner = "garglk";
>      repo = "garglk";
> -    rev = "d03391563fa75942fbf8f8deeeacf3a8be9fc3b0";
> -    sha256 = "0icwgc25gp7krq6zf66hljydc6vps6bb4knywnrfgnfcmcalqqx9";
> +    rev = "28b999f83542deee60f2447e4b6109b6db358f57";

I think I must have implemented some suggestion wrong, but I get:

    error: fetchurl requires a hash for fixed-output derivation: https://github.com/garglk/garglk/archive/2019.1.1.tar.gz
