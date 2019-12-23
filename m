From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add NVIDIA licenses
Date: Mon, 23 Dec 2019 18:38:00 +0000
Message-ID: <76233.rc360970435@nixpkgs.nixlore.dev>
In-Reply-To: <76233.rc360861728@nixpkgs.nixlore.dev>
References: <76233@nixpkgs.nixlore.dev> <76233.rc360861728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76233#discussion_r360970435
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -546,6 +546,18 @@ lib.mapAttrs (n: v: v // { shortName = n; }) {
>      fullName = "Non-Profit Open Software License 3.0";
>    };
>  
> +  nvidia_cuda = {

saw more licenses with `-` and `_` than camel but happy to change
