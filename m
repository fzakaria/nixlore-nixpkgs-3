From: "Rakesh4G" <Rakesh4G@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.imgaug: 0.3.0-patch
Date: Fri, 20 Dec 2019 05:20:14 +0000
Message-ID: <67494.rc360231273@nixpkgs.nixlore.dev>
In-Reply-To: <67494.rc360026634@nixpkgs.nixlore.dev>
References: <67494@nixpkgs.nixlore.dev> <67494.rc360026634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67494#discussion_r360231273
X-GitHub-Login: Rakesh4G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imgaug/default.nix b/pkgs/development/python-modules/imgaug/default.nix
> @@ -1,30 +1,54 @@
> [...]
>  
>    meta = with stdenv.lib; {
>      homepage = https://github.com/aleju/imgaug;
>      description = "Image augmentation for machine learning experiments";
>      license = licenses.mit;
> -    maintainers = with maintainers; [ cmcdragonkai ];
> -    broken = true; # opencv-python bindings aren't available yet, and look non-trivial
> +    maintainers = with maintainers; [ cmcdragonkai rakesh4g ];

Done.
