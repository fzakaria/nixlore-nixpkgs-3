From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redeclipse: init at 1.6.0
Date: Sun, 05 May 2019 08:24:37 +0000
Message-ID: <60952.rc281010428@nixpkgs.nixlore.dev>
In-Reply-To: <60952.rc280998193@nixpkgs.nixlore.dev>
References: <60952@nixpkgs.nixlore.dev> <60952.rc280998193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60952#discussion_r281010428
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

No, please redo your commits so there are only 2 on this branch: `maintainers: add lambda-11235` and `redeclipse: init at 1.6.0`.

You can use `git rebase` for that.
And afterwards you have to `git push --force`
