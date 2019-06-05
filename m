From: "vanschelven" <vanschelven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.strict-rfc3339: init at 0.7
Date: Wed, 05 Jun 2019 07:57:02 +0000
Message-ID: <62313.rc290618879@nixpkgs.nixlore.dev>
In-Reply-To: <62313.rc290492344@nixpkgs.nixlore.dev>
References: <62313@nixpkgs.nixlore.dev> <62313.rc290492344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62313#discussion_r290618879
X-GitHub-Login: vanschelven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2737,6 +2737,8 @@ in {
>  
>    python2-pythondialog = callPackage ../development/python-modules/python2-pythondialog { };
>  
> +  strict-rfc3339 = callPackage ../development/python-modules/strict-rfc3339 { };

Done
