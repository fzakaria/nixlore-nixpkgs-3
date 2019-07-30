From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: 2.79b -> 2.80
Date: Tue, 30 Jul 2019 19:27:44 +0000
Message-ID: <65606.rc308900819@nixpkgs.nixlore.dev>
In-Reply-To: <65606.rc308854126@nixpkgs.nixlore.dev>
References: <65606@nixpkgs.nixlore.dev> <65606.rc308854126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65606#discussion_r308900819
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -14,10 +14,11 @@ with lib;
> [...]
> -  name = "blender-2.79b";
> +  pname = "blender";
> +  version = "2.80";
>  
>    src = fetchurl {
> -    url = "https://download.blender.org/source/${name}.tar.gz";
> +    url = "https://download.blender.org/source/${pname}-${version}.tar.gz";
>      sha256 = "1g4kcdqmf67srzhi3hkdnr4z1ph4h9sza1pahz38mrj998q4r52c";

Looks okay here, probably just blender.org being hammered due to the release announcement. What with them being at SIGGRAPH to show it off and all ^.^
