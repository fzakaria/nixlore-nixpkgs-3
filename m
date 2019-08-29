From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openrazer: init at 2.6.0
Date: Thu, 29 Aug 2019 00:19:50 +0000
Message-ID: <64552.rc318843515@nixpkgs.nixlore.dev>
In-Reply-To: <64552.patch.d9f95c1b1ea1@nixpkgs.nixlore.dev>
References: <64552@nixpkgs.nixlore.dev> <64552.patch.d9f95c1b1ea1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64552#discussion_r318843515
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -5372,6 +5372,11 @@
>      githubId = 852967;
>      name = "Russell O'Connor";
>    };
> +  roelvandijk = {
> +    email = "roel@lambdacube.nl";
> +    github = "roelvandijk";

Since https://github.com/NixOS/nixpkgs/pull/66361 you need to add `githubId` as well.
