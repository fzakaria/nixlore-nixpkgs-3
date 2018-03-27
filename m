From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clean up rust.md docs
Date: Tue, 27 Mar 2018 18:45:57 +0000
Message-ID: <35587.rc177531967@nixpkgs.nixlore.dev>
In-Reply-To: <35587.r107419689@nixpkgs.nixlore.dev>
References: <35587@nixpkgs.nixlore.dev> <35587.r107419689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35587#discussion_r177531967
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.md b/doc/languages-frameworks/rust.md
> @@ -261,6 +264,43 @@ general. A number of other parameters can be overridden:
>    };
>    ```
>  
> +### Setting Up `nix-shell`
> +Oftentimes you want to develop code using `nix-env`. Using the example above,

nix-env -> nix-shell?
