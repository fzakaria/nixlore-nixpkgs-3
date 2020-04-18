From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/licenses: use https where possible
Date: Sat, 18 Apr 2020 21:27:03 +0000
Message-ID: <85517.rc410753060@nixpkgs.nixlore.dev>
In-Reply-To: <85517.rc410752874@nixpkgs.nixlore.dev>
References: <85517@nixpkgs.nixlore.dev> <85517.rc410752874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85517#discussion_r410753060
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -740,7 +740,7 @@ lib.mapAttrs (n: v: v // { shortName = n; }) {
>  
>    xfig = {
>      fullName = "xfig";
> -    url = "http://mcj.sourceforge.net/authors.html#xfig";
> +    url = "http://mcj.sourceforge.net/authors.html#xfig"; # http is broken

Good one! :-) Addressed in 2c45fa52a42c50cf3cd2dcc6483d2ed19d733025
