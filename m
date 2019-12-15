From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] subfinder: 2018-07-15 -> 2.2.4
Date: Sun, 15 Dec 2019 08:18:56 +0000
Message-ID: <75234.rc357961318@nixpkgs.nixlore.dev>
In-Reply-To: <75234.rc356638550@nixpkgs.nixlore.dev>
References: <75234@nixpkgs.nixlore.dev> <75234.rc356638550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75234#discussion_r357961318
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/subfinder/default.nix b/pkgs/tools/networking/subfinder/default.nix
> @@ -22,8 +22,8 @@ buildGoPackage {
>        subdomains for websites. Designed as a passive framework to be
>        useful for bug bounties and safe for penetration testing.
>      '';
> -    homepage = https://github.com/subfinder/subfinder;
> +    homepage = "https://github.com/projectdiscovery/subfinder";

I think that it serves well for documentation purposes, and is similar to most other derivations.
