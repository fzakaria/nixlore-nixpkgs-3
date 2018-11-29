From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimb: 3.1.0 -> 3.3.0
Date: Thu, 29 Nov 2018 15:53:21 +0000
Message-ID: <51232.rc237544412@nixpkgs.nixlore.dev>
In-Reply-To: <51232.patch.d57d4148f66e@nixpkgs.nixlore.dev>
References: <51232@nixpkgs.nixlore.dev> <51232.patch.d57d4148f66e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51232#discussion_r237544412
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/vimb/default.nix b/pkgs/applications/networking/browsers/vimb/default.nix
> @@ -4,11 +4,11 @@
> [...]
>    name = "vimb-${version}";
> -  version = "3.1.0";
> +  version = "3.3.0";
>  
>    src = fetchurl {
>      url = "https://github.com/fanglingsu/vimb/archive/${version}.tar.gz";
> -    sha256 = "1gws028c2v1zh6r142hmjvi2m447lwqqh65m6z3dzcar2yw35z3f";
> +    sha256 = "0v3daxs10nndxvcpvx8377aylfdismzkys5n5cs8m89c3fdy6vsw";

Should be also `fetchFromGitHub`.
