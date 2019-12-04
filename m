From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] connman-notify: 2014-06-23 -> 2019-10-05
Date: Wed, 04 Dec 2019 03:53:19 +0000
Message-ID: <74321.rc353538534@nixpkgs.nixlore.dev>
In-Reply-To: <74321.rc353463898@nixpkgs.nixlore.dev>
References: <74321@nixpkgs.nixlore.dev> <74321.rc353463898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74321#discussion_r353538534
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/connman/connman-notify/default.nix b/pkgs/tools/networking/connman/connman-notify/default.nix
> @@ -1,38 +1,28 @@
> [...]
> +    rev = "24b10a51721b54d932f4cd61ef2756423768c015";
> +    sha256 = "1k5b5y6114yna2cm0cq82xilicran63hrhlklgv7k3p89057xh8j";
>    };
>  
> -  nativeBuildInputs = [ makeWrapper ];
> +  format = "other";
>  
> -  buildInputs = [

Done.
