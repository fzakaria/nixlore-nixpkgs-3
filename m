From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: nixos-generate-config: document all the common things
Date: Fri, 04 Oct 2019 08:51:54 +0000
Message-ID: <36274.rc331401316@nixpkgs.nixlore.dev>
In-Reply-To: <36274.patch.8f3724ad2d4b@nixpkgs.nixlore.dev>
References: <36274@nixpkgs.nixlore.dev> <36274.patch.8f3724ad2d4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36274#discussion_r331401316
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
> @@ -605,35 +659,143 @@ sub multiLineList {
> [...]
> +  # Or maybe you just want to automatically login into your .xsession
> +  # script? Then don't enable any desktopManagers and uncomment the
> +  # following.
> +  #
> +  # services.xserver.displayManager.auto = {
> +  #   enable = true;
> +  #   user = "me";
> +  # };

Maybe this whole section could be marked as "for desktop use only"? Move the user stuff below it though.
