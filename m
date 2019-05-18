From: "bdesham" <bdesham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-repo-updater: init at 0.5
Date: Sat, 18 May 2019 16:28:55 +0000
Message-ID: <61266.rc285348052@nixpkgs.nixlore.dev>
In-Reply-To: <61266.rc285341937@nixpkgs.nixlore.dev>
References: <61266@nixpkgs.nixlore.dev> <61266.rc285341937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61266#discussion_r285348052
X-GitHub-Login: bdesham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -756,6 +756,8 @@ in
>  
>    git-fire = callPackage ../tools/misc/git-fire { };
>  
> +  git-repo-updater = callPackage ../development/tools/git-repo-updater { };

I didn’t know you could do this. Good idea!
