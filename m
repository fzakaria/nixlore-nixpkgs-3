From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amarok: add last.fm support, bump version
Date: Mon, 15 Jun 2020 01:38:41 +0000
Message-ID: <88016.rc439893259@nixpkgs.nixlore.dev>
In-Reply-To: <88016.rc439892172@nixpkgs.nixlore.dev>
References: <88016@nixpkgs.nixlore.dev> <88016.rc439892172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88016#discussion_r439893259
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13074,8 +13074,6 @@ in
>  
>    liblastfmSF = callPackage ../development/libraries/liblastfmSF { };
>  
> -  liblastfm = libsForQt5.callPackage ../development/libraries/liblastfm { };

Done.
