From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Sat, 14 Dec 2019 20:50:05 +0000
Message-ID: <60788.rc357937753@nixpkgs.nixlore.dev>
In-Reply-To: <60788.rc355798570@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev> <60788.rc355798570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#discussion_r357937753
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1886,6 +1886,8 @@ in
>  
>    massren = callPackage ../tools/misc/massren { };
>  
> +  mastodon = callPackage ../servers/mastodon { };

Thanks, I have moved it to the appropriate section
