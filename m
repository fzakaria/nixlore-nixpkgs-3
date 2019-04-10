From: "xrelkd" <xrelkd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brook: init at 20190401
Date: Wed, 10 Apr 2019 15:06:36 +0000
Message-ID: <59201.rc274010702@nixpkgs.nixlore.dev>
In-Reply-To: <59201.rc274002986@nixpkgs.nixlore.dev>
References: <59201@nixpkgs.nixlore.dev> <59201.rc274002986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59201#discussion_r274010702
X-GitHub-Login: xrelkd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/brook/default.nix b/pkgs/tools/networking/brook/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  goDeps = ./deps.nix;
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/txthinking/brook;
> +    description = "A cross-platform Proxy/VPN software";
> +    license = with licenses; [ gpl3 ];
> +    platforms = with platforms; [ linux ];

Thanks for the review!
I am sorry for writing `platforms = with platforms; [ linux ];`.
