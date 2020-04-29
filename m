From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gnome3: add docs
Date: Wed, 29 Apr 2020 15:45:45 +0000
Message-ID: <86288.rc417419047@nixpkgs.nixlore.dev>
In-Reply-To: <86288.rc417083447@nixpkgs.nixlore.dev>
References: <86288@nixpkgs.nixlore.dev> <86288.rc417083447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86288#discussion_r417419047
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome3.xml b/nixos/modules/services/x11/desktop-managers/gnome3.xml
> @@ -0,0 +1,246 @@
> [...]
> +   <title>Can I use LightDM with GNOME?</title>
> +
> +   <para>
> +    Yes you can, and any other display-manager in NixOS.
> +   </para>
> +
> +   <para>
> +    However, it doesn’t work correctly for the wayland session of GNOME yet.

That's right :+1:  though I believe ubuntu has patches we could use to make that work.
