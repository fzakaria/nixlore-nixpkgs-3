From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sasquatch: init
Date: Sat, 31 Aug 2019 22:47:20 +0000
Message-ID: <66600.rc319738381@nixpkgs.nixlore.dev>
In-Reply-To: <66600.patch.4c5e263e545c@nixpkgs.nixlore.dev>
References: <66600@nixpkgs.nixlore.dev> <66600.patch.4c5e263e545c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66600#discussion_r319738381
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -3900,6 +3900,11 @@
>      github = "pakhfn";
>      name = "Fedor Pakhomov";
>    };
> +  pamplemousse = {
> +    email = "xav.maso@gmail.com";
> +    github = "Pamplemousse";

As per brand new policy if you set `github` you must now also set `githubid`. Your `githubid` is [2647236](https://api.github.com/users/pamplemousse).
