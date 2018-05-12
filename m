From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwjs: 0.23.6 -> 0.30.1
Date: Sat, 12 May 2018 14:04:39 +0000
Message-ID: <39530.rc187773779@nixpkgs.nixlore.dev>
In-Reply-To: <39530.patch.5ad3001b82ea@nixpkgs.nixlore.dev>
References: <39530@nixpkgs.nixlore.dev> <39530.patch.5ad3001b82ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39530#discussion_r187773779
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/nwjs/default.nix b/pkgs/development/tools/nwjs/default.nix
> @@ -30,12 +30,12 @@ let
> [...]
> +  version = "0.30.1";
>  
>    src = fetchurl {
>      url = "http://dl.nwjs.io/v${version}/nwjs-v${version}-linux-${bits}.tar.gz";
>      sha256 = if bits == "x64" then
> -      "0ppyjspdvacarhdn4xd5i1pqgmf4z1bxnh1cry780489h25rcjgj" else
> +      "10gp8ixc9bmbs4h6i4cs8gw60gbz2kmz4n8377bs1dn6ccw6qwkv" else
>        "0c0j73vnzhsry5rdx41d954a29jmjnvzli728cfbjybfr51zdybg";

update hash for ia32
