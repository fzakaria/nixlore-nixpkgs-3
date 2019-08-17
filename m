From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] installation-device.nix: explain sshd usage, don't include clone-config
Date: Sat, 17 Aug 2019 23:42:43 +0000
Message-ID: <63773.rc314962981@nixpkgs.nixlore.dev>
In-Reply-To: <63773.rc314962563@nixpkgs.nixlore.dev>
References: <63773@nixpkgs.nixlore.dev> <63773.rc314962563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63773#discussion_r314962981
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/profiles/installation-device.xml b/nixos/doc/manual/configuration/profiles/installation-device.xml
> @@ -6,33 +6,31 @@
> [...]
> +  enabled, but configured to not autostart.
>   </para>
> -
>   <para>
> -  A message is shown to the user to start a display manager if needed, ssh with
> -  <xref linkend="opt-services.openssh.permitRootLogin"/> are enabled (but
> -  doesn't autostart). WPA Supplicant is also enabled without autostart.
> +  A message is shown to the user that he can log in either as

I went with

> A message is shown to the user to log in either as […]
