From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ell: 0.21 -> 0.22, iwd: 0.19 -> 0.20, add myself to maintainers
Date: Wed, 11 Sep 2019 08:17:14 +0000
Message-ID: <68063.rc323113385@nixpkgs.nixlore.dev>
In-Reply-To: <68063.patch.208fa6be8e92@nixpkgs.nixlore.dev>
References: <68063@nixpkgs.nixlore.dev> <68063.patch.208fa6be8e92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68063#discussion_r323113385
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/iwd/default.nix b/pkgs/os-specific/linux/iwd/default.nix
> @@ -65,6 +67,6 @@ stdenv.mkDerivation rec {
>      description = "Wireless daemon for Linux";
>      license = licenses.lgpl21;
>      platforms = platforms.linux;
> -    maintainers = [ maintainers.mic92 ];
> +    maintainers = with maintainers; [ mic92 dtzWill ];

To be honest, I stopped using iwd because it does not work with my eduroam network.
You could drop me therefore as well.
