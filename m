From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] znc: add option to enable unicode support
Date: Thu, 18 Oct 2018 19:48:08 +0000
Message-ID: <48678.rc226441582@nixpkgs.nixlore.dev>
In-Reply-To: <48678.rc226439810@nixpkgs.nixlore.dev>
References: <48678@nixpkgs.nixlore.dev> <48678.rc226439810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48678#discussion_r226441582
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/znc/default.nix b/pkgs/applications/networking/znc/default.nix
> @@ -3,6 +3,7 @@
>  , withPython ? false, python3
>  , withTcl ? false, tcl
>  , withCyrus ? true, cyrus_sasl
> +, withUnicode ? false, icu

Updated
