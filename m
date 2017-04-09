From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hidapi: fix macos
Date: Sun, 09 Apr 2017 20:21:58 +0000
Message-ID: <24761.rc110551936@nixpkgs.nixlore.dev>
In-Reply-To: <24761.rc110538537@nixpkgs.nixlore.dev>
References: <24761@nixpkgs.nixlore.dev> <24761.rc110538537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24761#discussion_r110551936
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hidapi/default.nix b/pkgs/development/libraries/hidapi/default.nix
> @@ -10,7 +11,9 @@ stdenv.mkDerivation rec {
>      sha256 = "13d5jkmh9nh4c2kjch8k8amslnxapa9vkqzrk1z6rqmw8qgvzbkj";
>    };
>  
> -  buildInputs = [ autoreconfHook pkgconfig udev libusb ];
> +  buildInputs = [ autoreconfHook pkgconfig fox ]

:+1:
