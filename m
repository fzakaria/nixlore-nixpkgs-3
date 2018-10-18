From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] znc: add option to enable unicode support
Date: Thu, 18 Oct 2018 19:42:12 +0000
Message-ID: <48678.rc226439810@nixpkgs.nixlore.dev>
In-Reply-To: <48678.patch.503318127acf@nixpkgs.nixlore.dev>
References: <48678@nixpkgs.nixlore.dev> <48678.patch.503318127acf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48678#discussion_r226439810
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/znc/default.nix b/pkgs/applications/networking/znc/default.nix
> @@ -3,6 +3,7 @@
>  , withPython ? false, python3
>  , withTcl ? false, tcl
>  , withCyrus ? true, cyrus_sasl
> +, withUnicode ? false, icu

Should probably be enabled by default.

Check the closure size difference with that.
