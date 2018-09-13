From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.28_=E2=86=92_3.30?=
Date: Thu, 13 Sep 2018 18:12:26 +0000
Message-ID: <45950.rc217483582@nixpkgs.nixlore.dev>
In-Reply-To: <45950.rc217477604@nixpkgs.nixlore.dev>
References: <45950@nixpkgs.nixlore.dev> <45950.rc217477604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45950#discussion_r217483582
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/flatpak/fix-test-paths.patch b/pkgs/development/libraries/flatpak/fix-test-paths.patch
> @@ -9,16 +9,7 @@
>           sed -e 's/^/# /' < bwrap-result
>           echo "1..0 # SKIP Cannot run bwrap"
>           exit 0
> -@@ -323,7 +323,7 @@

The patches didn't apply, in particular the `skip_without_python2` function is gone. Probably should've left an explanation in the commit message. Looks like there's no python2 support anymore.
