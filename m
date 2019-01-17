From: "ngerstle-cognite" <ngerstle-cognite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postman: 6.3.0 -> 6.7.1
Date: Thu, 17 Jan 2019 11:04:18 +0000
Message-ID: <54101.rc248626595@nixpkgs.nixlore.dev>
In-Reply-To: <54101.rc248625253@nixpkgs.nixlore.dev>
References: <54101@nixpkgs.nixlore.dev> <54101.rc248625253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54101#discussion_r248626595
X-GitHub-Login: ngerstle-cognite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/postman/default.nix b/pkgs/development/web/postman/default.nix
> @@ -2,11 +2,11 @@
> [...]
>    name = "postman-${version}";
> -  version = "6.3.0";
> +  version = "6.7.1";
>  
>    src = fetchurl {
>      url = "https://dl.pstmn.io/download/version/${version}/linux64";
> -    sha256 = "09m511y977478567lc28mhy68b99ssajzhirc1c4anxnvvs7s6fa";
> +    sha256 = "091k51km4lfxlksm8imkr30yli0zzbbajqp0fdk7r6migzm5k960";

Now I am as well, I wonder why it worked last night with the different sha sum...
will fix.
