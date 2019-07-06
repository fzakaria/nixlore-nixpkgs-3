From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skaffold: 0.30.0 -> 0.34.1
Date: Sat, 06 Jul 2019 04:25:01 +0000
Message-ID: <64341.rc300819512@nixpkgs.nixlore.dev>
In-Reply-To: <64341.patch.9941cc3129c1@nixpkgs.nixlore.dev>
References: <64341@nixpkgs.nixlore.dev> <64341.patch.9941cc3129c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64341#discussion_r300819512
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/skaffold/default.nix b/pkgs/development/tools/skaffold/default.nix
> @@ -2,8 +2,8 @@
>  
>  buildGoPackage rec {
>    name = "skaffold-${version}";
> -  version = "0.30.0";
> -  # rev is the 0.30.0 commit, mainly for skaffold version command output
> +  version = "0.33.0";
> +  # rev is the 0.33.0 commit, mainly for skaffold version command output
>    rev = "fe31429012110e6fd70f97971288bd266ba95bed";

is it normal that the rev wasn't changed even though the comment points at another version ?
