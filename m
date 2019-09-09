From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] funkwhale: init at 0.20.0
Date: Mon, 09 Sep 2019 01:10:37 +0000
Message-ID: <53416.rc322039918@nixpkgs.nixlore.dev>
In-Reply-To: <53416.r285244196@nixpkgs.nixlore.dev>
References: <53416@nixpkgs.nixlore.dev> <53416.r285244196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53416#discussion_r322039918
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4199,6 +4199,11 @@
>      githubId = 104795;
>      name = "Marek Mahut";
>    };
> +  mmai = {
> +    email = "henri.bourcereau@gmail.com";
> +    github = "mmai";

Since https://github.com/NixOS/nixpkgs/pull/66361 you need to provide the githubId, see comment at the top of this file
