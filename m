From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.markdown: 2.6.10 -> 3.0.1
Date: Fri, 14 Dec 2018 14:54:48 +0000
Message-ID: <52058.rc241780242@nixpkgs.nixlore.dev>
In-Reply-To: <52058.patch.c79bb2456174@nixpkgs.nixlore.dev>
References: <52058@nixpkgs.nixlore.dev> <52058.patch.c79bb2456174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52058#discussion_r241780242
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/markdown/default.nix b/pkgs/development/python-modules/markdown/default.nix
> @@ -7,17 +7,14 @@
> [...]
>      inherit pname version;
> -    sha256 = "cfa536d1ee8984007fcecc5a38a493ff05c174cb74cb2341dafd175e6bc30851";
> +    sha256 = "0z6v8649sr434d5r5zmrhydka7v7f9yas4bwcgkcs0650jdhybnh";
>    };
>  
> -  # error: invalid command 'test'
> -#   doCheck = false;
> -

I removed the comment because the tests pass
