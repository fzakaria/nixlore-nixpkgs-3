From: "sondr3" <sondr3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-ignore: init at v0.2.0
Date: Sat, 23 Feb 2019 16:51:34 +0000
Message-ID: <56248.rc259584881@nixpkgs.nixlore.dev>
In-Reply-To: <56248@nixpkgs.nixlore.dev>
References: <56248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56248#discussion_r259584881
X-GitHub-Login: sondr3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -723,6 +723,8 @@ in
>  
>    git-fire = callPackage ../tools/misc/git-fire { };
>  
> +  git-ignore = callPackage ../tools/misc/git-ignore { };

A bit unsure about where I should place it, it might be a better fit in `development` instead of `tools`, but I am not sure about the separation.
