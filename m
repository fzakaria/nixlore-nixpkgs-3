From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liferea: 1.12.4 -> 1.12.6
Date: Sat, 26 Jan 2019 03:18:32 +0000
Message-ID: <54583.rc251186263@nixpkgs.nixlore.dev>
In-Reply-To: <54583.rc251065575@nixpkgs.nixlore.dev>
References: <54583@nixpkgs.nixlore.dev> <54583.rc251065575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54583#discussion_r251186263
X-GitHub-Login: samueldr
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

I can answer, the `releases/download` source used here was a manual upload using the [*releases*](https://help.github.com/articles/creating-releases/) feature from GitHub. They probably used a release-time command to generate the source tarballs and then used GitHub to host them.
