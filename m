From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cups-toshiba-estudio: init at 7.51
Date: Thu, 06 Apr 2017 13:27:21 +0000
Message-ID: <24676.rc110160429@nixpkgs.nixlore.dev>
In-Reply-To: <24676.rc110157363@nixpkgs.nixlore.dev>
References: <24676@nixpkgs.nixlore.dev> <24676.rc110157363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24676#discussion_r110160429
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/estudio/default.nix b/pkgs/misc/cups/drivers/estudio/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +  phases = [ "unpackPhase"
> +             "preInstall"
> +             "installPhase" ];
> +
> +  preInstall = ''
> +    ls
> +    patchShebangs lib/
> +    head lib/cups/filter/est6550_Authentication

Yeah, off it goes
