From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc450: enable to default option disable-initial-exec-tls
Date: Sun, 22 Mar 2020 08:35:27 +0000
Message-ID: <82711.rc396067671@nixpkgs.nixlore.dev>
In-Reply-To: <82711@nixpkgs.nixlore.dev>
References: <82711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82711#discussion_r396067671
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/malloc.nix b/nixos/modules/config/malloc.nix
> @@ -22,6 +22,14 @@ let
>        '';
>      };
>  
> +    jemalloc450-mysql = {

```suggestion
    jemalloc-mysql = {
```
