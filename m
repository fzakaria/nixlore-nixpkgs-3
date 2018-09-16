From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emby: 3.4.1.0 -> 3.5.2.0
Date: Sun, 16 Sep 2018 01:43:14 +0000
Message-ID: <44884.rc217899732@nixpkgs.nixlore.dev>
In-Reply-To: <44884.rc209393248@nixpkgs.nixlore.dev>
References: <44884@nixpkgs.nixlore.dev> <44884.rc209393248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44884#discussion_r217899732
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/emby/default.nix b/pkgs/servers/emby/default.nix
> @@ -1,20 +1,20 @@
> [...]
>    name = "emby-${version}";
> -  version = "3.4.1.0";
> +  version = "3.5.2.0";
>  
>    src = fetchurl {
> -    url = "https://github.com/MediaBrowser/Emby/releases/download/${version}/Emby.Mono.zip";
> -    sha256 = "08jr6v8xhmiwbby0lfvpjrlma280inwh5qp6v4p93lzd07fjynh5";
> +    url = "https://github.com/MediaBrowser/Emby.Releases/releases/download/${version}/embyserver-mono_${version}.zip";

Maybe [this](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=emby-server-git) is it though I think this will be blocked by us not having msbuild.
