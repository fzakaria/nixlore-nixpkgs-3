From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/misc/cups/drivers: add brother mfcl3770cdw
Date: Fri, 15 Feb 2019 23:14:42 +0000
Message-ID: <55531.rc257421322@nixpkgs.nixlore.dev>
In-Reply-To: <55531.patch.64b2dc8039d3@nixpkgs.nixlore.dev>
References: <55531@nixpkgs.nixlore.dev> <55531.patch.64b2dc8039d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55531#discussion_r257421322
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/brother/mfcl3770cdw/default.nix b/pkgs/misc/cups/drivers/brother/mfcl3770cdw/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +  version = "1.0.2-0";
> +  src = fetchurl {
> +    url = "https://download.brother.com/welcome/dlf103935/${model}pdrv-${version}.i386.deb";
> +    sha256 = "09fhbzhpjymhkwxqyxzv24b06ybmajr6872yp7pri39595mhrvay";
> +  };
> +  reldir = "opt/brother/Printers/${model}/";
> +
> +in rec {

Another sneaky whitespace at the end of line.
