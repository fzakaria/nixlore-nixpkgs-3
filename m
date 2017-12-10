From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginxModules.ModSecurity-beta: 2017-06-17 -> 2017-08-23
Date: Sun, 10 Dec 2017 01:08:59 +0000
Message-ID: <32449.rc155935970@nixpkgs.nixlore.dev>
In-Reply-To: <32449.patch.2c7912ce4938@nixpkgs.nixlore.dev>
References: <32449@nixpkgs.nixlore.dev> <32449.patch.2c7912ce4938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32449#discussion_r155935970
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
> @@ -51,8 +51,8 @@
> [...]
>        owner = "SpiderLabs";
>        repo = "ModSecurity-nginx";
> -      rev = "abbf2c47f6f3205484a1a9db618e067dce213b89";
> -      sha256 = "04ar51bnqjca6g4p2irymgdmc8rh5nsi8ml43srm4krllnkvw8qn";
> +      rev = "a2a5858d249222938c2f5e48087a922c63d7f9d8";
> +      sha256 = "1zj0fq35hddzf7b3x40xlbss866lg7w2vd1bbm8g1hcq1ny2s84n";
>      };
>      inputs = [ pkgs.curl pkgs.geoip pkgs.libmodsecurity pkgs.libxml2 pkgs.lmdb pkgs.yajl ];

There is no `libmodsecurity` package. Is `modsecurity_standalone` wanted here instead?
How did you test this?
