From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc/network-manager: updates
Date: Thu, 30 Jan 2020 15:16:12 +0000
Message-ID: <78838.rc373009507@nixpkgs.nixlore.dev>
In-Reply-To: <78838.patch.cbce59a9cc35@nixpkgs.nixlore.dev>
References: <78838@nixpkgs.nixlore.dev> <78838.patch.cbce59a9cc35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78838#discussion_r373009507
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/network-manager.xml b/nixos/doc/manual/configuration/network-manager.xml
> @@ -28,17 +28,22 @@
>    <command>nmtui</command> (curses-based terminal user interface). See their
>    manual pages for details on their usage. Some desktop environments (GNOME,
>    KDE) have their own configuration tools for NetworkManager. On XFCE, there is
> -  no configuration tool for NetworkManager by default: by adding
> -  `networkmanagerapplet` to the list of system packages, the
> +  no configuration tool for NetworkManager by default: by enabling <xref linkend="opt-programs.nm-applet.enable"/>, the
>    graphical applet will be installed and will launch automatically when XFCE is

```suggestion
   graphical applet will be installed and will launch automatically when the graphical session is is
```
It's not specific to XFCE but can be used without a DE even.
