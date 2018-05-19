From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WireGuard: Make tools available on other platforms
Date: Sat, 19 May 2018 15:23:11 +0000
Message-ID: <40744.rc189437038@nixpkgs.nixlore.dev>
In-Reply-To: <40744.rc189430963@nixpkgs.nixlore.dev>
References: <40744@nixpkgs.nixlore.dev> <40744.rc189430963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40744#discussion_r189437038
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5500,6 +5500,8 @@ with pkgs;
>  
>    whois = callPackage ../tools/networking/whois { };
>  
> +  wireguard-tools = callPackage ../tools/networking/wireguard-tools { };

@Mic92: wireguard-tools indeed seems to be an upstream-approved name for that package. See https://github.com/Homebrew/homebrew-core/pull/27863 for example.
