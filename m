From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agda-categories: init at 0.1
Date: Tue, 17 Dec 2019 00:55:30 +0000
Message-ID: <74773.rc358543016@nixpkgs.nixlore.dev>
In-Reply-To: <74773.patch.bca7b3db2a56@nixpkgs.nixlore.dev>
References: <74773@nixpkgs.nixlore.dev> <74773.patch.bca7b3db2a56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74773#discussion_r358543016
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/agda/agda-categories/depend.patch b/pkgs/development/libraries/agda/agda-categories/depend.patch
> @@ -0,0 +1,9 @@
> +diff --git a/agda-categories.agda-lib b/agda-categories.agda-lib
> +index cc76242..888b196 100644
> +--- a/agda-categories.agda-lib
> ++++ b/agda-categories.agda-lib
> +@@ -1,3 +1,2 @@
> + name: agda-categories
> +-depend: standard-library

Perhaps `AgdaStdLib` is badly named so it can't detect it. Probably it'd not be too hard to figure out what this agda-lib stuff is looking for and make it so that AgdaStdLib dependency is picked up by it without changing this file.
