From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnscrypt-proxy service: auto-updated resolver list
Date: Sat, 22 Oct 2016 18:07:37 +0000
Message-ID: <17445.rc84581981@nixpkgs.nixlore.dev>
In-Reply-To: <17445.patch.2f912bf0a3b0@nixpkgs.nixlore.dev>
References: <17445@nixpkgs.nixlore.dev> <17445.patch.2f912bf0a3b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17445#discussion_r84581981
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dnscrypt-proxy.nix b/nixos/modules/services/networking/dnscrypt-proxy.nix
> @@ -178,7 +178,7 @@ in
>  
>          ${resolverList} r,
>        }
> -    ''));
> +    '')); # */

what is this?
