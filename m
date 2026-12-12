From: "thetayloredman" <thetayloredman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/mautrix: unify bridge modules
Date: Sat, 12 Dec 2026 00:00:39 +0000
Message-ID: <581772.rc4895503822@nixpkgs.nixlore.dev>
In-Reply-To: <581772.patch.dfcadc664d33@nixpkgs.nixlore.dev>
References: <581772@nixpkgs.nixlore.dev> <581772.patch.dfcadc664d33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581772#discussion_r4895503822
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212000039.YJHdUwrNA7rASPixI9UDwuTdtqObRdiR0lmHq_OUNbY@z>

> diff --git a/pkgs/by-name/ma/mautrix-telegram/package.nix b/pkgs/by-name/ma/mautrix-telegram/package.nix
> @@ -1,115 +1,54 @@
> [...]
> +  tags = lib.optional withGoolm "goolm";
> +
>    meta = {
>      homepage = "https://github.com/mautrix/telegram";
>      description = "Matrix-Telegram hybrid puppeting/relaybot bridge";
>      license = lib.licenses.agpl3Plus;
>      platforms = lib.platforms.linux;
>      maintainers = with lib.maintainers; [

If you could add me (`logn`) to maintainers please, that would be great.
