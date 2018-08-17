From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gsignond: init at 1.0.7
Date: Fri, 17 Aug 2018 17:55:26 +0000
Message-ID: <43133.rc210986553@nixpkgs.nixlore.dev>
In-Reply-To: <43133.patch.923e2af1d497@nixpkgs.nixlore.dev>
References: <43133@nixpkgs.nixlore.dev> <43133.patch.923e2af1d497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43133#discussion_r210986553
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12464,6 +12466,19 @@ with pkgs;
>  
>    zziplib = callPackage ../development/libraries/zziplib { };
>  
> +  gsignond = callPackage ../development/libraries/gsignond { };

Do we need to expose it? Would not something like pidgin does be cleaner?
