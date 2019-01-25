From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liferea: 1.12.4 -> 1.12.6
Date: Fri, 25 Jan 2019 17:23:50 +0000
Message-ID: <54583.rc251065575@nixpkgs.nixlore.dev>
In-Reply-To: <54583.patch.6d94f6ea1a0a@nixpkgs.nixlore.dev>
References: <54583@nixpkgs.nixlore.dev> <54583.patch.6d94f6ea1a0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54583#discussion_r251065575
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/newsreaders/liferea/default.nix b/pkgs/applications/networking/newsreaders/liferea/default.nix
> @@ -6,13 +6,13 @@
> [...]
>    pname = "liferea";
> -  version = "1.12.4";
> +  version = "1.12.6";
>  in stdenv.mkDerivation rec {
> -  name = "${pname}-${version}";
> +  name = "${pname}-${version}b";
>  
>    src = fetchurl {

We could change this to use fetchFromGitHub as well, then we don't have a need for the `name` attribute
