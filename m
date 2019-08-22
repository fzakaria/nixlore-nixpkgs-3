From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_celluloid:_0.16_=E2=86=92_0.17?=
Date: Thu, 22 Aug 2019 17:34:28 +0000
Message-ID: <67256.rc316800977@nixpkgs.nixlore.dev>
In-Reply-To: <67256.patch.991c1ebeb1a9@nixpkgs.nixlore.dev>
References: <67256@nixpkgs.nixlore.dev> <67256.patch.991c1ebeb1a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67256#discussion_r316800977
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -111,6 +111,7 @@ mapAliases ({
>    gettextWithExpat = gettext; # 2016-02-19
>    git-hub = gitAndTools.git-hub; # added 2016-04-29
>    glib_networking = glib-networking; # added 2018-02-25
> +  gnome-mpv = celluloid; # added 2019-10-22

```suggestion
  gnome-mpv = celluloid; # added 2019-08-22
```
