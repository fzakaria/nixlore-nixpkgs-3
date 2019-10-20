From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kustomize: 3.1.0 -> 3.3.1
Date: Sun, 20 Oct 2019 19:54:39 +0000
Message-ID: <71453.rc336794166@nixpkgs.nixlore.dev>
In-Reply-To: <71453.rc336792964@nixpkgs.nixlore.dev>
References: <71453@nixpkgs.nixlore.dev> <71453.rc336792964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71453#discussion_r336794166
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kustomize/default.nix b/pkgs/development/tools/kustomize/default.nix
> @@ -1,29 +1,29 @@
> [...]
>      repo = pname;
>      owner = "kubernetes-sigs";
>    };
>  
> -  modSha256 = "0w8sp73pmj2wqrg7x7z8diglyfq6c6gn9mmck0k1gk90nv7s8rf1";
> +  sourceRoot = "source/kustomize";
> +
> +  modSha256 = "0yypvhc4ain2zf1zc0g2jk2rng3c7js2nn31rf358s46r2q5f31g";

this makes sense, I think i did this before i changed sourceRoot
