From: "haslersn" <haslersn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-appraise: init unstable at 2018-02-26
Date: Mon, 17 Sep 2018 13:10:14 +0000
Message-ID: <46781.rc218061399@nixpkgs.nixlore.dev>
In-Reply-To: <46781.patch.69f028ea017f@nixpkgs.nixlore.dev>
References: <46781@nixpkgs.nixlore.dev> <46781.patch.69f028ea017f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46781#discussion_r218061399
X-GitHub-Login: haslersn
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

It seems like the commit was on February 27th.
