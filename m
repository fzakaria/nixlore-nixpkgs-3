From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elastix: 4.9.0 -> 5.0.0 (and mark unbroken)
Date: Mon, 18 Nov 2019 18:29:34 +0000
Message-ID: <71710.rc347539682@nixpkgs.nixlore.dev>
In-Reply-To: <71710.rc347518445@nixpkgs.nixlore.dev>
References: <71710@nixpkgs.nixlore.dev> <71710.rc347518445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71710#discussion_r347539682
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/biology/elastix/default.nix b/pkgs/development/libraries/science/biology/elastix/default.nix
> @@ -1,13 +1,14 @@
> [...]
>  
> -  src = fetchurl {
> -    url    = "https://github.com/SuperElastix/${pname}/archive/${pversion}.tar.gz";
> -    sha256 = "02pbln36nq98xxfyqwlxg7b6gmigdq4fgfqr9mym1qn58aj04shg";
> +  src = fetchFromGitHub {
> +    owner  = "SuperElastix";
> +    repo   = pname;
> +    rev    = "4c1441bcbc29782b5cbf100a40a433e6689d5ffe";

Done.
