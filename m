From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix permanent redirct issues detected by Repology
Date: Fri, 02 Mar 2018 06:09:37 +0000
Message-ID: <36107.rc171770690@nixpkgs.nixlore.dev>
In-Reply-To: <36107.patch.a2e1dae1745a@nixpkgs.nixlore.dev>
References: <36107@nixpkgs.nixlore.dev> <36107.patch.a2e1dae1745a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36107#discussion_r171770690
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/tarsnapper/remove-argparse.patch b/pkgs/tools/backup/tarsnapper/remove-argparse.patch
> @@ -1,7 +1,7 @@
>  --- tarsnapper-0.4-src.org/setup.py	1980-01-02 00:00:00.000000000 +0000
>  +++ tarsnapper-0.4-src/setup.py	2017-07-16 10:54:36.596499451 +0100
>  @@ -45,6 +45,6 @@
> -       url='http://github.com/miracle2k/tarsnapper',

This will break the patch
