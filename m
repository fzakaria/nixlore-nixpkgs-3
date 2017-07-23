From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5ct module: expose qtstyleplugins
Date: Sun, 23 Jul 2017 09:57:16 +0000
Message-ID: <26761.rc128914992@nixpkgs.nixlore.dev>
In-Reply-To: <26761.rc128914880@nixpkgs.nixlore.dev>
References: <26761@nixpkgs.nixlore.dev> <26761.rc128914880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26761#discussion_r128914992
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/autorandr.nix b/nixos/modules/services/misc/autorandr.nix
> @@ -30,4 +30,5 @@ in {
>  
>    };
>  
> +  meta.maintainers = [ maintainers.gnidorah ];

@peterhoeg Done, thanks!
