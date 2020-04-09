From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] oauth2_proxy: 3.2.0 -> 5.1.0
Date: Thu, 09 Apr 2020 15:16:12 +0000
Message-ID: <79840.rc406279829@nixpkgs.nixlore.dev>
In-Reply-To: <79840.patch.d31bb1e35074@nixpkgs.nixlore.dev>
References: <79840@nixpkgs.nixlore.dev> <79840.patch.d31bb1e35074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79840#discussion_r406279829
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/oauth2_proxy/default.nix b/pkgs/servers/oauth2_proxy/default.nix
> @@ -2,21 +2,26 @@
> [...]
> +  buildFlagsArray = ("-ldflags=-X main.VERSION=${version}");
> +
>    meta = with lib; {
> -    description = "A reverse proxy that provides authentication with Google, Github or other provider";
> +    description = "A reverse proxy that provides authentication with Google, Github, or other providers";
>      homepage = https://github.com/pusher/oauth2_proxy/;
>      license = licenses.mit;
>      maintainers = [ maintainers.yorickvp ];

it would be very useful if you could add yourself as a maintainer :)
