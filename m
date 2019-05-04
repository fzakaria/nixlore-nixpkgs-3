From: "lambda-11235" <lambda-11235@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redeclipse: init at 1.6.0
Date: Sat, 04 May 2019 23:23:56 +0000
Message-ID: <60952.rc280998312@nixpkgs.nixlore.dev>
In-Reply-To: <60952.rc280998193@nixpkgs.nixlore.dev>
References: <60952@nixpkgs.nixlore.dev> <60952.rc280998193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60952#discussion_r280998312
X-GitHub-Login: lambda-11235
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2648,6 +2648,11 @@
>      github = "lasandell";
>      name = "Luke Sandell";
>    };
> +  lambda-11235 = {

How would I do that now that I've commited the package? The maintainer line needs to be there to build the package, which means I'd have to commit it before the package right? Any thoughts?

Edit: nvm, seems that it compiles without a maintainer, so I removed and then added myself to maintainers.
