From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redeclipse: init at 1.6.0
Date: Sat, 04 May 2019 23:30:22 +0000
Message-ID: <60952.rc280998444@nixpkgs.nixlore.dev>
In-Reply-To: <60952.rc280998193@nixpkgs.nixlore.dev>
References: <60952@nixpkgs.nixlore.dev> <60952.rc280998193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60952#discussion_r280998444
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2648,6 +2648,11 @@
>      github = "lasandell";
>      name = "Luke Sandell";
>    };
> +  lambda-11235 = {

Yeah, you can create it as a commit before. You'll need to redo the commits again.
One to add yourself and the other to add the package. You know how to use `git commit --amend` and `git rebase`?
