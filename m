From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scryer-prolog: init at 0.8.127
Date: Fri, 25 Sep 2020 02:24:49 +0000
Message-ID: <75395.rc494710430@nixpkgs.nixlore.dev>
In-Reply-To: <75395.patch.b201f0dce09d@nixpkgs.nixlore.dev>
References: <75395@nixpkgs.nixlore.dev> <75395.patch.b201f0dce09d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75395#discussion_r494710430
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4110,6 +4110,12 @@
>      githubId = 115218;
>      name = "Felix Richter";
>    };
> +  malbarbo = {

### If you are adding yourself to the maintainer list
Typically, have two commits:
* Commit 1: The changes without adding a maintainer.
* Commit 2: Adds you to the maintainers list and adds you as maintainer of the package
