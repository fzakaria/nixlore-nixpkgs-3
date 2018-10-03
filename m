From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubernetes-helm: 2.10.0 -> 2.11.0
Date: Wed, 03 Oct 2018 20:23:46 +0000
Message-ID: <47783.rc222454646@nixpkgs.nixlore.dev>
In-Reply-To: <47783.patch.5ab5e3c1734e@nixpkgs.nixlore.dev>
References: <47783@nixpkgs.nixlore.dev> <47783.patch.5ab5e3c1734e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47783#discussion_r222454646
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/default.nix b/pkgs/applications/networking/cluster/helm/default.nix
> @@ -5,10 +5,10 @@ let
>           then "linux-amd64"
>           else "darwin-amd64";
>    checksum = if isLinux
> -             then "1zig6ihmxcaw2wsbdd85yf1zswqcifw0hvbp1zws7r5ihd4yv8hg"
> +             then "18bk4zqdxdrdcl34qay5mpzzywy9srmpz3mm91l0za6nhqapb902"
>               else "1l8y9i8vhibhwbn5kn5qp722q4dcx464kymlzy2bkmhiqbxnnkkw";

The darwin checksum was not updated.
