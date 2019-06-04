From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.strict-rfc3339: init at 0.7
Date: Tue, 04 Jun 2019 20:52:53 +0000
Message-ID: <62313.rc290492344@nixpkgs.nixlore.dev>
In-Reply-To: <62313.patch.ee1be1207170@nixpkgs.nixlore.dev>
References: <62313@nixpkgs.nixlore.dev> <62313.patch.ee1be1207170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62313#discussion_r290492344
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2737,6 +2737,8 @@ in {
>  
>    python2-pythondialog = callPackage ../development/python-modules/python2-pythondialog { };
>  
> +  strict-rfc3339 = callPackage ../development/python-modules/strict-rfc3339 { };

Can you sort this with another attribute that in alphabetical  succession?
It's not really alphabetical but that still helps to reduce merge conflicts.
