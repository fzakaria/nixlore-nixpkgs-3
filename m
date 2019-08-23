From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] syncthingtray: init at 0.9.1
Date: Fri, 23 Aug 2019 14:37:29 +0000
Message-ID: <65480.rc317162612@nixpkgs.nixlore.dev>
In-Reply-To: <65480.rc316865550@nixpkgs.nixlore.dev>
References: <65480@nixpkgs.nixlore.dev> <65480.rc316865550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65480#discussion_r317162612
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/syncthingtray/default.nix b/pkgs/applications/misc/syncthingtray/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +, qtutilities
> +, cmake
> +, kio
> +, plasma-framework
> +, qttools
> +, webviewSupport ? false
> +, jsSupport ? false
> +, enableKioPluginSupport ? false

Makes sense.
