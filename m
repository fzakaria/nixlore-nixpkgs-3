From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] moka-icon-theme: 5.3.6 -> 5.4.0, faba-icon-theme: 2016-09-13 -> 4.3
Date: Wed, 20 Jun 2018 21:34:26 +0000
Message-ID: <42308.rc196950112@nixpkgs.nixlore.dev>
In-Reply-To: <42308.patch.ef7c6e081d3b@nixpkgs.nixlore.dev>
References: <42308@nixpkgs.nixlore.dev> <42308.patch.ef7c6e081d3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42308#discussion_r196950112
X-GitHub-Login: Mic92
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

ofBorg gets `166wanxa4azqff6h0cw0n98c3gc4zlvjynmigz8v7cq5d4s7jg9h` as a checksum here.
