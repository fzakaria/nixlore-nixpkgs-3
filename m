From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modemmanager: rename ModemManager.service to modem-manager.service
Date: Wed, 18 Oct 2017 10:39:01 +0000
Message-ID: <30452.rc145376431@nixpkgs.nixlore.dev>
In-Reply-To: <30452.rc145242170@nixpkgs.nixlore.dev>
References: <30452@nixpkgs.nixlore.dev> <30452.rc145242170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30452#discussion_r145376431
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/modem-manager/default.nix b/pkgs/tools/networking/modem-manager/default.nix
> @@ -30,7 +31,8 @@ stdenv.mkDerivation rec {
>    '';
>  
>    postInstall = ''
> -    mv $out/$out/etc/systemd/system/ModemManager.service $out/etc/systemd/system
> +    # rename to modem-manager to be in style
> +    mv $out/$out/etc/systemd/system/ModemManager.service $out/etc/systemd/system/modem-manager.service

So it seems I have a different opinion then @domenkozar in 2014.
