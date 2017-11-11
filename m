From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Fix multiple cves
Date: Sat, 11 Nov 2017 02:48:34 +0000
Message-ID: <31437.rc150372277@nixpkgs.nixlore.dev>
In-Reply-To: <31437.patch.8c8f8472439a@nixpkgs.nixlore.dev>
References: <31437@nixpkgs.nixlore.dev> <31437.patch.8c8f8472439a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31437#discussion_r150372277
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/partclone/default.nix b/pkgs/tools/backup/partclone/default.nix
> @@ -4,13 +4,13 @@
> [...]
> +  version = "0.3.11";
>  
>    src = fetchFromGitHub {
>      owner = "Thomas-Tsai";
>      repo = "partclone";
>      rev = version;
> -    sha256 = "0gw47pchqshhm00yf34qgxh6bh2jfryv0sm7ghwn77bv5gzwr481";
> +    sha256 = "1gw47pchqshhm00yf34qgxh6bh2jfryv0sm7ghwn77bv5gzwr481";

This sha256 is invalid, it should be `0bv15i0gxym4dv48rgaavh8p94waryn1l6viis6qh5zm9cd08skg`.
