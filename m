From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] komodo-python-dbgp: init at 11.0
Date: Wed, 04 Dec 2019 15:09:11 +0000
Message-ID: <69148.rc353798762@nixpkgs.nixlore.dev>
In-Reply-To: <69148.patch.6ed6b8ea8259@nixpkgs.nixlore.dev>
References: <69148@nixpkgs.nixlore.dev> <69148.patch.6ed6b8ea8259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69148#discussion_r353798762
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17730,6 +17730,8 @@ in
>  
>    das_watchdog = callPackage ../tools/system/das_watchdog { };
>  
> +  komodo-python-dbgp = callPackage ../development/tools/komodo-python-dbgp {};

`all-packages.nix` are *not strictly* alphabetized, but could you try keeping that at least in some way?
