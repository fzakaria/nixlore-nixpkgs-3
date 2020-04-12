From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtkit: 0.11 -> 0.13
Date: Sun, 12 Apr 2020 01:38:06 +0000
Message-ID: <85030.rc407132045@nixpkgs.nixlore.dev>
In-Reply-To: <85030.rc407131489@nixpkgs.nixlore.dev>
References: <85030@nixpkgs.nixlore.dev> <85030.rc407131489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85030#discussion_r407132045
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rtkit/default.nix b/pkgs/os-specific/linux/rtkit/default.nix
> @@ -1,43 +1,46 @@
> [...]
> -  ];
> -
>    patches = [
> -    # Drop removed ControlGroup stanza
>      (fetchpatch {
> -      url = "http://git.0pointer.net/rtkit.git/patch/?id=6c28e20c0be2f616a025059fda0ffac84e7f4f17";
> -      sha256 = "0lsxk5nv08i1wjb4xh20i5fcwg3x0qq0k4f8bc0r9cczph2sv7ck";
> +      url = "https://patch-diff.githubusercontent.com/raw/heftig/rtkit/pull/19.patch";

Fixed
