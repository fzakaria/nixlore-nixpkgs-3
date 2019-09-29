From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aws-sam-cli: 0.16.1 -> 0.19.0
Date: Sun, 29 Sep 2019 11:55:17 +0000
Message-ID: <66125.rc329350918@nixpkgs.nixlore.dev>
In-Reply-To: <66125.rc329349657@nixpkgs.nixlore.dev>
References: <66125@nixpkgs.nixlore.dev> <66125.rc329349657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66125#discussion_r329350918
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/aws-sam-cli/default.nix b/pkgs/development/tools/aws-sam-cli/default.nix
> @@ -26,14 +35,13 @@ let
>  in
>  
>  with py.pkgs;
> -
>  buildPythonApplication rec {
>    pname = "aws-sam-cli";
> -  version = "0.16.1";
> +  version = "0.19.0";

busting my chops... lol :rofl:
