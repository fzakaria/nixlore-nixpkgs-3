From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-utax: init at 20140115
Date: Tue, 08 May 2018 06:49:51 +0000
Message-ID: <40152.rc186631117@nixpkgs.nixlore.dev>
In-Reply-To: <40152.patch.98501d065883@nixpkgs.nixlore.dev>
References: <40152@nixpkgs.nixlore.dev> <40152.patch.98501d065883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40152#discussion_r186631117
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/utax/default.nix b/pkgs/misc/cups/drivers/utax/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +      Supported printer-series: CD*, CDC*, CLP*, DC*, LP*, TA*.
> +
> +      Available languages: English, French, German, Italian, Portuguese, Spanish.
> +      By default, only the English PPD-versions are installed.
> +      '';
> +    homepage = "http://www.utax.de/";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.rkoe ];

Please add yourself to https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix
