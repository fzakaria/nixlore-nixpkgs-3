From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liferea: 1.12.4 -> 1.12.6
Date: Fri, 25 Jan 2019 18:03:14 +0000
Message-ID: <54583.rc251080004@nixpkgs.nixlore.dev>
In-Reply-To: <54583.rc251065575@nixpkgs.nixlore.dev>
References: <54583@nixpkgs.nixlore.dev> <54583.rc251065575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54583#discussion_r251080004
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

@vbgl I'm very confused about this, I tried it out myself and can't get it to build with fetchFromGitHub... So I think we can ignore that for this case...
