From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pytest-dependency: fix build
Date: Thu, 02 May 2019 02:59:06 +0000
Message-ID: <60280.rc280278690@nixpkgs.nixlore.dev>
In-Reply-To: <60280.rc280277055@nixpkgs.nixlore.dev>
References: <60280@nixpkgs.nixlore.dev> <60280.rc280277055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60280#discussion_r280278690
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-dependency/default.nix b/pkgs/development/python-modules/pytest-dependency/default.nix
> @@ -9,8 +9,19 @@ buildPythonPackage rec {
>      sha256 = "bda0ef48e6a44c091399b12ab4a7e580d2dd8294c222b301f88d7d57f47ba142";
>    };
>  
> +  patches = [

I think the comment is good enough. There's not really a lot to say about the patch.
