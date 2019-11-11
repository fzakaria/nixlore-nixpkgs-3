From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix package metadata like version and homepage
Date: Mon, 11 Nov 2019 01:27:09 +0000
Message-ID: <72922.rc344531230@nixpkgs.nixlore.dev>
In-Reply-To: <72922.rc344513679@nixpkgs.nixlore.dev>
References: <72922@nixpkgs.nixlore.dev> <72922.rc344513679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72922#discussion_r344531230
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/xf86-input-cmt/default.nix b/pkgs/os-specific/linux/xf86-input-cmt/default.nix
> @@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
>      description = "Chromebook touchpad driver.";
>      license = licenses.bsd3;
>      platforms = platforms.linux;
> -    homepage = "www.github.com/hugegreenbug/xf86-input-cmt";
> +    homepage = "https://www.github.com/hugegreenbug/xf86-input-cmt";

What do you mean? Does `fetchFromGitHub` generate a URL?
