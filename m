From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emby: 3.4.1.0 -> 3.5.2.0
Date: Sat, 11 Aug 2018 14:54:10 +0000
Message-ID: <44884.rc209428770@nixpkgs.nixlore.dev>
In-Reply-To: <44884.rc209393248@nixpkgs.nixlore.dev>
References: <44884@nixpkgs.nixlore.dev> <44884.rc209393248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44884#discussion_r209428770
X-GitHub-Login: bachp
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

I don't think emby is [publishing their build process](https://emby.media/community/index.php?/topic/51614-instructions-to-build-netcore-version-from-source/?p=496010).
