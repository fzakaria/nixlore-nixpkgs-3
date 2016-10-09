From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mgba: git-20160325 -> 0.5.1
Date: Sun, 09 Oct 2016 11:46:36 +0000
Message-ID: <19366.rc82520881@nixpkgs.nixlore.dev>
In-Reply-To: <19366.rc82510498@nixpkgs.nixlore.dev>
References: <19366@nixpkgs.nixlore.dev> <19366.rc82510498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19366#discussion_r82520881
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/mgba/default.nix b/pkgs/misc/emulators/mgba/default.nix
> @@ -1,21 +1,18 @@
> [...]
> +  version = "0.5.1";
>  
> -  src = fetchgit {
> -    url = "https://github.com/mgba-emu/mgba.git";
> -    rev = "be2641c77b4a438e0db487bc82b43bc27a26e0c2";
> -    sha256 = "1wxywfbkgqvb0j9cyz4nwsfzhxrdjcmvz1k7rljmy4bz1pjcglj1";
> +  src = fetchurl {
> +    url = "https://github.com/mgba-emu/mgba/archive/${version}.tar.gz";

I don't know about it... There is some sensible difference?
