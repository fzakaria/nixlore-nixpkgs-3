From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] link-grammar: init at 5.5.0
Date: Sat, 29 Sep 2018 05:49:55 +0000
Message-ID: <46863.rc221417159@nixpkgs.nixlore.dev>
In-Reply-To: <46863.patch.62c4a16ff1e2@nixpkgs.nixlore.dev>
References: <46863@nixpkgs.nixlore.dev> <46863.patch.62c4a16ff1e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46863#discussion_r221417159
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1421,6 +1421,8 @@ with pkgs;
>  
>    libxnd = callPackage ../development/libraries/libxnd { };
>  
> +  link-grammar = callPackages ../tools/text/link-grammar { };

Should be singular, callPackage
