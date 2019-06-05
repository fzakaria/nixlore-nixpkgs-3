From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-quick-stats: init at 2.0.8
Date: Wed, 05 Jun 2019 15:57:07 +0000
Message-ID: <62730.rc290814596@nixpkgs.nixlore.dev>
In-Reply-To: <62730.patch.214aac55b145@nixpkgs.nixlore.dev>
References: <62730@nixpkgs.nixlore.dev> <62730.patch.214aac55b145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62730#discussion_r290814596
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/default.nix b/pkgs/applications/version-management/git-and-tools/default.nix
> @@ -131,6 +131,8 @@ let
>  
>    gitstatus = callPackage ./gitstatus { };
>  
> +  git-quick-stats = callPackage ./git-quick-stats { };

can this be moved to between `git-open` and `git-radar`
