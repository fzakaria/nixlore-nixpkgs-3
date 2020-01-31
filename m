From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.science.math.scs: 2.0.2 -> 2.1.1
Date: Fri, 31 Jan 2020 06:05:50 +0000
Message-ID: <78896.rc373327781@nixpkgs.nixlore.dev>
In-Reply-To: <78896.patch.c13bf84d45c1@nixpkgs.nixlore.dev>
References: <78896@nixpkgs.nixlore.dev> <78896.patch.c13bf84d45c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78896#discussion_r373327781
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/scs/default.nix b/pkgs/development/libraries/science/math/scs/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "2.1.1";
>  
>    src = fetchFromGitHub {
>      owner = "cvxgrp";
>      repo = "scs";
> -    rev = "v${version}";
> -    sha256 = "17lbcmcsniqlyzgbzmjipfd0rrk25a8hzh7l5wl2wp1iwsd8c3a9";
> +    rev = "${version}";

```suggestion
    rev = version;
```
