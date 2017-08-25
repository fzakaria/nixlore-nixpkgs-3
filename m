From: "Fresheyeball" <Fresheyeball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update kubes to 1.7.0
Date: Fri, 25 Aug 2017 22:42:15 +0000
Message-ID: <28575.rc135366700@nixpkgs.nixlore.dev>
In-Reply-To: <28575.rc135366057@nixpkgs.nixlore.dev>
References: <28575@nixpkgs.nixlore.dev> <28575.rc135366057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28575#discussion_r135366700
X-GitHub-Login: Fresheyeball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubernetes/default.nix b/pkgs/applications/networking/cluster/kubernetes/default.nix
> @@ -40,6 +40,11 @@ stdenv.mkDerivation rec {
>      patchShebangs ./hack
>    '';
>  
> +  preBuild = ''
> +    echo "verion:"

Done!
