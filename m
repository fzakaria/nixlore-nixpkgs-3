From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: update default cases from KDM/KDE4 to SDDM/KDE5
Date: Fri, 10 Feb 2017 09:34:04 +0000
Message-ID: <22610.rc100498943@nixpkgs.nixlore.dev>
In-Reply-To: <22610.patch.b12564cc1b83@nixpkgs.nixlore.dev>
References: <22610@nixpkgs.nixlore.dev> <22610.patch.b12564cc1b83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22610#discussion_r100498943
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
> @@ -1,5 +1,5 @@
>  # This module declares the options to define a *display manager*, the
> -# program responsible for handling X logins (such as xdm, kdm, gdb, or
> +# program responsible for handling X logins (such as xdm, gdb, or

We might as well fix the "gdb" display manager :-)
