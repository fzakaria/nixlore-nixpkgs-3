From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Use closureInfo for building system tarballs and Docker container
Date: Tue, 13 Nov 2018 07:40:17 +0000
Message-ID: <49855.rc232923974@nixpkgs.nixlore.dev>
In-Reply-To: <49855.patch.4259f7575e5a@nixpkgs.nixlore.dev>
References: <49855@nixpkgs.nixlore.dev> <49855.patch.4259f7575e5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49855#discussion_r232923974
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-system-tarball.sh b/nixos/lib/make-system-tarball.sh
> @@ -14,8 +13,6 @@ stripSlash() {
>      if test "${res:0:1}" = /; then res=${res:1}; fi
>  }
>  
> -touch pathlist

Do you know why this was there?
