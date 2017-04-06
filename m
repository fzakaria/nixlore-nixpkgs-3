From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cups-toshiba-estudio: init at 7.51
Date: Thu, 06 Apr 2017 13:12:39 +0000
Message-ID: <24676.rc110157218@nixpkgs.nixlore.dev>
In-Reply-To: <24676.patch.29673bf8ee31@nixpkgs.nixlore.dev>
References: <24676@nixpkgs.nixlore.dev> <24676.patch.29673bf8ee31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24676#discussion_r110157218
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/estudio/default.nix b/pkgs/misc/cups/drivers/estudio/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +# TOSHIBA e-STUDIO5540C
> +# TOSHIBA e-STUDIO5560C
> +# TOSHIBA e-STUDIO6506AC
> +# TOSHIBA e-STUDIO6540C
> +# TOSHIBA e-STUDIO6550C
> +# TOSHIBA e-STUDIO6560C
> +# TOSHIBA e-STUDIO6570C
> +# TOSHIBA e-STUDIO7506AC

It might make sense to put that in the meta.longDescription to make it searchable as a user.
