From: "rlupton20" <rlupton20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] helm (kubernetes): init at v2.0.2
Date: Sun, 11 Dec 2016 16:19:29 +0000
Message-ID: <21075.rc91859074@nixpkgs.nixlore.dev>
In-Reply-To: <21075.rc91858856@nixpkgs.nixlore.dev>
References: <21075@nixpkgs.nixlore.dev> <21075.rc91858856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21075#discussion_r91859074
X-GitHub-Login: rlupton20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13341,6 +13341,8 @@ in
>  
>    hello = callPackage ../applications/misc/hello { };
>  
> +  kubernetes_helm = callPackage ../applications/networking/cluster/helm { };

I'll rename it to `kubernetes-helm`. I think the `t` on the end of `kubernetes` is a bit odd - a  typo?
