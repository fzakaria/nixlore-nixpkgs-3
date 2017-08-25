From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update kubes to 1.7.0
Date: Fri, 25 Aug 2017 22:36:43 +0000
Message-ID: <28575.rc135366057@nixpkgs.nixlore.dev>
In-Reply-To: <28575.patch.1b1a1e7060ea@nixpkgs.nixlore.dev>
References: <28575@nixpkgs.nixlore.dev> <28575.patch.1b1a1e7060ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28575#discussion_r135366057
X-GitHub-Login: Mic92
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

this should be probably removed again.
