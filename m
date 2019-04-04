From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnscrypt-proxy2: 2.0.21 -> 2.0.22
Date: Thu, 04 Apr 2019 21:16:21 +0000
Message-ID: <58985.rc272370841@nixpkgs.nixlore.dev>
In-Reply-To: <58985.patch.4e3b2654ec93@nixpkgs.nixlore.dev>
References: <58985@nixpkgs.nixlore.dev> <58985.patch.4e3b2654ec93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58985#discussion_r272370841
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dnscrypt-proxy/2.x/default.nix b/pkgs/tools/networking/dnscrypt-proxy/2.x/default.nix
> @@ -2,15 +2,15 @@
> [...]
> +  version = "2.0.22";
>  
>    goPackagePath = "github.com/jedisct1/dnscrypt-proxy";
>  
>    src = fetchFromGitHub {
>      owner = "jedisct1";
>      repo = "dnscrypt-proxy";
>      rev = "${version}";

```suggestion
    rev = version;
```
