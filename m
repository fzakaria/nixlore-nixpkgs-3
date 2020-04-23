From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] oauth2_proxy: 3.2.0 -> 5.1.0
Date: Thu, 23 Apr 2020 10:14:18 +0000
Message-ID: <79840.rc413691435@nixpkgs.nixlore.dev>
In-Reply-To: <79840.patch.d31bb1e35074@nixpkgs.nixlore.dev>
References: <79840@nixpkgs.nixlore.dev> <79840.patch.d31bb1e35074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79840#discussion_r413691435
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/oauth2_proxy/default.nix b/pkgs/servers/oauth2_proxy/default.nix
> @@ -2,23 +2,28 @@
> [...]
> -  
> +  version = "5.1.0";
> +
>    goPackagePath = "github.com/pusher/${pname}";
>  
>    src = fetchFromGitHub {
>      repo = pname;
>      owner = "pusher";

This has been redirected to oauth2-proxy/oauth2-proxy.
