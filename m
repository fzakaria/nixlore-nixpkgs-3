From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] faac: 1.29.3 -> 1.29.9.2
Date: Sat, 09 Dec 2017 07:56:34 +0000
Message-ID: <32475.rc155916088@nixpkgs.nixlore.dev>
In-Reply-To: <32475.patch.0431971eae93@nixpkgs.nixlore.dev>
References: <32475@nixpkgs.nixlore.dev> <32475.patch.0431971eae93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32475#discussion_r155916088
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/faac/default.nix b/pkgs/development/libraries/faac/default.nix
> @@ -8,11 +8,11 @@ assert mp4v2Support -> (mp4v2 != null);
> [...]
>    name = "faac-${version}";
> -  version = "1.29.3";
> +  version = "1.29.9.2";
>  
>    src = fetchurl {
>      url = "mirror://sourceforge/faac/${name}.tar.gz";
> -    sha256 = "0gssrz2vq52mj8x2hvdqc9bwkp64s4f4g7yj7ac6dwxs8dw8kwnf";
> +    sha256 = "0gssrz2rq52mj8x2hvdqc9bwkp64s4f4g7yj7ac6dwxs8dw8kwnf";

should be `0wf781vp7rzmxkx5h0w8j2i4xc63iixxikgbvvkdljbwhffj0pyl`
