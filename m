From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnscrypt-proxy2: 2.0.15 -> 2.0.17, add NixOS module
Date: Sun, 11 Nov 2018 01:36:01 +0000
Message-ID: <48289.rc232471644@nixpkgs.nixlore.dev>
In-Reply-To: <48289.patch.7606c28e8dad@nixpkgs.nixlore.dev>
References: <48289@nixpkgs.nixlore.dev> <48289.patch.7606c28e8dad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48289#discussion_r232471644
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dnscrypt-proxy/2.x/default.nix b/pkgs/tools/networking/dnscrypt-proxy/2.x/default.nix
> @@ -1,24 +1,19 @@
> [...]
>    };
>  
>    meta = with stdenv.lib; {
> -    description = "A tool that provides secure DNS resolution";
> -
> +    description = "DNS over HTTPS and DNSCrypt proxy";
>      license = licenses.isc;
> -    homepage = https://dnscrypt.info/;

Why remove `homepage`?
