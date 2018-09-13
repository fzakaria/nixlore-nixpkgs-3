From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.28_=E2=86=92_3.30?=
Date: Thu, 13 Sep 2018 18:17:33 +0000
Message-ID: <45950.rc217485199@nixpkgs.nixlore.dev>
In-Reply-To: <45950@nixpkgs.nixlore.dev>
References: <45950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45950#discussion_r217485199
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/flatpak/fix-test-paths.patch b/pkgs/development/libraries/flatpak/fix-test-paths.patch
> @@ -35,21 +26,18 @@
> [...]
>   mkdir -p ${DIR}/usr/lib
>   ln -s ../lib ${DIR}/usr/lib64
> -@@ -35,73 +36,27 @@
> - else
> -     cp `which ldconfig` ${DIR}/usr/bin
> - fi
> --LIBS=`mktemp`
> --BINS=`mktemp`

Hmm, this probably shouldn't have been deleted though, when I look at it again. Not a big deal, but they're unused so.
