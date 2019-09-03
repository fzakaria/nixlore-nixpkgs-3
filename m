From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/modules/services/x11/hardware/: add cmt module
Date: Tue, 03 Sep 2019 17:01:24 +0000
Message-ID: <67241.rc320379131@nixpkgs.nixlore.dev>
In-Reply-To: <67241.patch.00b8bf416c2e@nixpkgs.nixlore.dev>
References: <67241@nixpkgs.nixlore.dev> <67241.patch.00b8bf416c2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67241#discussion_r320379131
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -3181,6 +3181,12 @@
>      githubId = 1047859;
>      name = "Kaz Wesley";
>    };
> +  kcalvinalvin = {
> +    email = "calvin@kcalvinalvin.info";
> +    github = "kcalvinalvin";
> +    githubId = "37185887";

Should be an integer, not a string
