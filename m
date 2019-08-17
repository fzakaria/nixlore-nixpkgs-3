From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] installation-device.nix: explain sshd usage, don't include clone-config
Date: Sat, 17 Aug 2019 23:25:07 +0000
Message-ID: <63773.rc314962563@nixpkgs.nixlore.dev>
In-Reply-To: <63773.patch.1515afe8796c@nixpkgs.nixlore.dev>
References: <63773@nixpkgs.nixlore.dev> <63773.patch.1515afe8796c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63773#discussion_r314962563
X-GitHub-Login: worldofpeace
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

```suggestion
  A message is shown to the user that they can log in either as
```
