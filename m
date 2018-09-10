From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emby: 3.4.1.0 -> 3.5.2.0
Date: Mon, 10 Sep 2018 09:23:57 +0000
Message-ID: <44884.rc216253391@nixpkgs.nixlore.dev>
In-Reply-To: <44884.rc209393248@nixpkgs.nixlore.dev>
References: <44884@nixpkgs.nixlore.dev> <44884.rc209393248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44884#discussion_r216253391
X-GitHub-Login: numinit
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

Does any of this look helpful?

https://github.com/MediaBrowser/Emby.Build/tree/master/builders/emby-server/debfiles
