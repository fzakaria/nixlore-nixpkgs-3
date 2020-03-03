From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtail: 3.0.0-rc4 -> 3.0.0-rc34
Date: Tue, 03 Mar 2020 10:27:47 +0000
Message-ID: <79356.rc386926762@nixpkgs.nixlore.dev>
In-Reply-To: <79356.patch.0ac00f0d3082@nixpkgs.nixlore.dev>
References: <79356@nixpkgs.nixlore.dev> <79356.patch.0ac00f0d3082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79356#discussion_r386926762
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/mtail/default.nix b/pkgs/servers/monitoring/mtail/default.nix
> @@ -1,22 +1,24 @@
> [...]
> +  version = "3.0.0-rc34";
>  
>    src = fetchFromGitHub {
>      owner = "google";
>      repo = "mtail";
> -    rev = "v${version}";
> -    sha256 = "1n7pqvid48ayn15qfpgpbsx0iqg24x08wphzpc08mlfw47gq7jg3";
> +    rev = "7b4270cb6e8b6ed1f2febe48e370cb68d38681f9";

Why don't you use https://github.com/google/mtail/releases ?
