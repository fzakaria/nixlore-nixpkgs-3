From: "happy-river" <happy-river@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Tue, 10 Dec 2019 01:15:37 +0000
Message-ID: <60788.rc355798570@nixpkgs.nixlore.dev>
In-Reply-To: <60788.patch.c33dcb16e525@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev> <60788.patch.c33dcb16e525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#discussion_r355798570
X-GitHub-Login: happy-river
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1886,6 +1886,8 @@ in
>  
>    massren = callPackage ../tools/misc/massren { };
>  
> +  mastodon = callPackage ../servers/mastodon { };

I recently realized that `all-packages.nix` is supposed to be sorted by directory.  Obviously lots of other people have missed that too. But to avoid adding to the disorder, Mastodon's proper place in the Servers section is down around line 15145, just before `mattermost`.
