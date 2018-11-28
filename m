From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mnist: init at 2018-11-16
Date: Wed, 28 Nov 2018 07:10:17 +0000
Message-ID: <50448.rc236961189@nixpkgs.nixlore.dev>
In-Reply-To: <50448.rc236672561@nixpkgs.nixlore.dev>
References: <50448@nixpkgs.nixlore.dev> <50448.rc236672561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50448#discussion_r236961189
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3752,6 +3752,8 @@ with pkgs;
>  
>    mmv = callPackage ../tools/misc/mmv { };
>  
> +  mnist = callPackage ../data/machine-learning/mnist { };

Done.
