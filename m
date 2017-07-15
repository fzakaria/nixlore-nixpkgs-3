From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scyther: init at 1.1.3
Date: Sat, 15 Jul 2017 21:23:27 +0000
Message-ID: <27006.rc127593305@nixpkgs.nixlore.dev>
In-Reply-To: <27006.rc127592152@nixpkgs.nixlore.dev>
References: <27006@nixpkgs.nixlore.dev> <27006.rc127592152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27006#discussion_r127593305
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/programming/scyther/default.nix b/pkgs/applications/science/programming/scyther/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +}:
> +let
> +  version = "v1.1.3";
> +in
> +stdenv.mkDerivation {
> +  name = "scyther-${version}";
> +  src = fetchFromGitHub {
> +    rev = "v1.1.3";

Thanks, didn't notice that, fixed now
