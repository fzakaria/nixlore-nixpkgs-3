From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bamf: 2018-02-07 -> 0.5.4
Date: Fri, 09 Nov 2018 19:17:36 +0000
Message-ID: <50052.rc232363847@nixpkgs.nixlore.dev>
In-Reply-To: <50052.patch.c72f48f71919@nixpkgs.nixlore.dev>
References: <50052@nixpkgs.nixlore.dev> <50052.patch.c72f48f71919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50052#discussion_r232363847
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/bamf/default.nix b/pkgs/development/libraries/bamf/default.nix
> @@ -3,14 +3,15 @@
> [...]
>  
>    outputs = [ "out" "dev" "devdoc" ];
>  
>    src = fetchgit {
>      url = https://git.launchpad.net/~unity-team/bamf;
> -    rev = "0.5.3+18.04.20180207.2-0ubuntu1";
> -    sha256 = "0hvbgzi0mzzzvcamd9mi1ykbk2l6zxffspyk5fpik8bij56nhzym";
> +    rev = "0.5.4";

Use the version attribute.
