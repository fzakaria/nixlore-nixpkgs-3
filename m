From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-utax: init at 20140115
Date: Tue, 08 May 2018 06:58:44 +0000
Message-ID: <40152.rc186632927@nixpkgs.nixlore.dev>
In-Reply-To: <40152.patch.98501d065883@nixpkgs.nixlore.dev>
References: <40152@nixpkgs.nixlore.dev> <40152.patch.98501d065883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40152#discussion_r186632927
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/utax/default.nix b/pkgs/misc/cups/drivers/utax/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +      directly from the manufacturer.
> +      UTAX printers are mostly re-branded Kyocera printers.
> +      Only for Linux i686 and x86_64.
> +
> +      Supported printer-series: CD*, CDC*, CLP*, DC*, LP*, TA*.
> +
> +      Available languages: English, French, German, Italian, Portuguese, Spanish.
> +      By default, only the English PPD-versions are installed.

Maybe you could also give a hint how one would install additional languages into nixos.
