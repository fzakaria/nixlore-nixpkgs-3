From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tora: fix build
Date: Sat, 01 Jun 2019 18:17:25 +0000
Message-ID: <62398.rc289614321@nixpkgs.nixlore.dev>
In-Reply-To: <62398.patch.bbb1b9f87f56@nixpkgs.nixlore.dev>
References: <62398@nixpkgs.nixlore.dev> <62398.patch.bbb1b9f87f56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62398#discussion_r289614321
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/tora/default.nix b/pkgs/development/tools/tora/default.nix
> @@ -6,13 +6,13 @@ let
>  
>  in mkDerivation rec {
>    name = "tora-${version}";
> -  version = "3.1";
> +  version = "unstable-2019-04-10";

There is a release it's just not tagged https://github.com/tora-tool/tora/commit/39bf2837779bf458fc72a9f0e49271152e57829f
