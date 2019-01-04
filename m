From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python{2,3}Packages.pytest-repeat: fix build
Date: Fri, 04 Jan 2019 00:22:39 +0000
Message-ID: <53360.rc245174536@nixpkgs.nixlore.dev>
In-Reply-To: <53360.patch.536e8af502e2@nixpkgs.nixlore.dev>
References: <53360@nixpkgs.nixlore.dev> <53360.patch.536e8af502e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53360#discussion_r245174536
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-repeat/default.nix b/pkgs/development/python-modules/pytest-repeat/default.nix
> @@ -14,6 +15,13 @@ buildPythonPackage rec {
>      sha256 = "0axbrpqal3cqw9zq6dakdbg49pnf5gvyvq6yn93hp1ayc7fnhzk3";
>    };
>  
> +  patches = [

Looks great. Though I think a comment for context is needed.
