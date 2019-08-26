From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.qgit: 2.8 -> 2.9
Date: Mon, 26 Aug 2019 11:34:47 +0000
Message-ID: <67491.rc317563053@nixpkgs.nixlore.dev>
In-Reply-To: <67491.rc317557356@nixpkgs.nixlore.dev>
References: <67491@nixpkgs.nixlore.dev> <67491.rc317557356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67491#discussion_r317563053
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/qgit/default.nix b/pkgs/applications/version-management/git-and-tools/qgit/default.nix
> @@ -16,7 +17,7 @@ stdenv.mkDerivation rec {
>  
>    enableParallelBuilding = true;

Accoring to ```git blame```:

```
031138b7f02a (Orivej Desh            2017-12-02 06:20:07 +0000 110)     if ! [[ -v enableParallelBuilding ]]; then
031138b7f02a (Orivej Desh            2017-12-02 06:20:07 +0000 111)         enableParallelBuilding=1
031138b7f02a (Orivej Desh            2017-12-02 06:20:07 +0000 112)         echo "cmake: enabled parallel building"
031138b7f02a (Orivej Desh            2017-12-02 06:20:07 +0000 113)     fi
```
