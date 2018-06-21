From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] moka-icon-theme: 5.3.6 -> 5.4.0, faba-icon-theme: 2016-09-13 -> 4.3
Date: Thu, 21 Jun 2018 00:57:38 +0000
Message-ID: <42308.rc196984661@nixpkgs.nixlore.dev>
In-Reply-To: <42308.rc196950112@nixpkgs.nixlore.dev>
References: <42308@nixpkgs.nixlore.dev> <42308.rc196950112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42308#discussion_r196984661
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/moka-icon-theme/default.nix b/pkgs/data/icons/moka-icon-theme/default.nix
> @@ -1,24 +1,18 @@
> [...]
> +  version = "5.4.0";
>  
>    src = fetchFromGitHub {
>      owner = "snwh";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "17f8k8z8xvib4hkxq0cw9j7bhdpqpv5frrkyc4sbyildcbavzzbr";
> +    sha256 = "015l02im4mha5z91dbchxf6xkp66d346bg3xskwg0rh3lglhjsrd";

It seems that the checksum differ on darwin and linux.
