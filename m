From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gti: 2016-12-07 -> 1.6.1
Date: Sat, 12 Aug 2017 09:11:11 +0000
Message-ID: <28184.rc132814291@nixpkgs.nixlore.dev>
In-Reply-To: <28184.patch.9e7fcccaaa7e@nixpkgs.nixlore.dev>
References: <28184@nixpkgs.nixlore.dev> <28184.patch.9e7fcccaaa7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28184#discussion_r132814291
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gti/default.nix b/pkgs/tools/misc/gti/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "1.6.1";
>  
>    src = fetchFromGitHub {
>      owner = "rwos";
>      repo = "gti";
> -    rev = "d78001bd5b4b6f6ad853b4ec810e9a1ecde1ee32";
> -    sha256 = "0449h9m16x542fy6gmhqqkvkg7z7brxw5vmb85nkk1gdlr9pl1mr";
> +    rev = "11c9ec607b7802ee37410f56c5acfcf062b49993";

IMHO we should use the `v1.6.1` tag here.
