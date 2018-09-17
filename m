From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-appraise: init unstable at 2018-02-26
Date: Mon, 17 Sep 2018 13:14:43 +0000
Message-ID: <46781.rc218062830@nixpkgs.nixlore.dev>
In-Reply-To: <46781.rc218061399@nixpkgs.nixlore.dev>
References: <46781@nixpkgs.nixlore.dev> <46781.rc218061399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46781#discussion_r218062830
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-appraise/default.nix b/pkgs/applications/version-management/git-and-tools/git-appraise/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, buildGoPackage, fetchgit, fetchhg, fetchbzr, fetchsvn }:
> +
> +buildGoPackage rec {
> +  name = "git-appraise-unstable-${version}";
> +  version = "2018-02-26";

ah… because of my timezone I guess
```
git show 2414523
commit 2414523905939525559e4b2498c5597f86193b61 (HEAD -> master, origin/master, origin/HEAD)
Merge: 0cd354a 7c60f9d
Author: Omar Jarjur <ojarjur@google.com>
Date:   Mon Feb 26 21:36:54 2018 -0500
```
