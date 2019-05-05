From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fasttext: init at 0.2.0
Date: Sun, 05 May 2019 06:29:17 +0000
Message-ID: <60781.rc281006406@nixpkgs.nixlore.dev>
In-Reply-To: <60781.rc280991737@nixpkgs.nixlore.dev>
References: <60781@nixpkgs.nixlore.dev> <60781.rc280991737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60781#discussion_r281006406
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14051,6 +14051,8 @@ in
>  
>    lwan = callPackage ../servers/http/lwan { };
>  
> +  fasttext = callPackage ../applications/science/machine-learning/fasttext { };

Thanks! Fixed.
