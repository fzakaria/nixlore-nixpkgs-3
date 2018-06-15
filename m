From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Crystal: 0.24.2 -> 0.25.0
Date: Fri, 15 Jun 2018 17:09:50 +0000
Message-ID: <41834.rc195807949@nixpkgs.nixlore.dev>
In-Reply-To: <41834.patch.577d54bb1692@nixpkgs.nixlore.dev>
References: <41834@nixpkgs.nixlore.dev> <41834.patch.577d54bb1692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41834#discussion_r195807949
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
> @@ -2,11 +2,11 @@
> [...]
>  
>    src = fetchurl {
>      url = "https://github.com/crystal-lang/crystal/archive/${version}.tar.gz";
> -    sha256 = "1l7nrrfgz1yxxjphypwzlxj6dbari20p71zb4l0gix09lmas8l6y";
> +    sha256 = "1pnx21ky6cqfyv6df4mmjnyd1yh1bvcqkdzq6f0mk0yrkcl57k3q";
>    };
>  
>    prebuiltName = "crystal-0.24.2-1";

I think we can update prebuilt binaries to 0.25 now? As it have been released 10 hours ago
