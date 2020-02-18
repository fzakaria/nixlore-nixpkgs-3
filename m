From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pantheon: add docs
Date: Tue, 18 Feb 2020 16:40:03 +0000
Message-ID: <80451.rc380794047@nixpkgs.nixlore.dev>
In-Reply-To: <80451.patch.3be04570e06e@nixpkgs.nixlore.dev>
References: <80451@nixpkgs.nixlore.dev> <80451.patch.3be04570e06e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80451#discussion_r380794047
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/pantheon.xml b/nixos/modules/services/x11/desktop-managers/pantheon.xml
> @@ -0,0 +1,158 @@
> [...]
> +<xref linkend="opt-services.xserver.displayManager.lightdm.enable"/> = false;
> +</programlisting>
> +   but please be aware using Pantheon without LightDM as a display manager will break screenlocking from the UI.
> +   The NixOS module for Pantheon installs all of Pantheon's default applications. If you'd like to not install Pantheon's apps, set
> +<programlisting>
> +<xref linkend="opt-services.pantheon.apps.enable"/> = false;
> +</programlisting>
> +   You can also use <xref linkend="opt-environment.pantheon.excludePackages"/> to remove any other app (like geary).

```suggestion
   You can also use <xref linkend="opt-environment.pantheon.excludePackages"/> to remove any other app (like Geary).
```
or
```suggestion
   You can also use <xref linkend="opt-environment.pantheon.excludePackages"/> to remove any other app (like <package>geary</package>).
```
