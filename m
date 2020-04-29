From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gnome3: add docs
Date: Wed, 29 Apr 2020 05:57:00 +0000
Message-ID: <86288.rc417082247@nixpkgs.nixlore.dev>
In-Reply-To: <86288@nixpkgs.nixlore.dev>
References: <86288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86288#discussion_r417082247
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome3.xml b/nixos/modules/services/x11/desktop-managers/gnome3.xml
> @@ -0,0 +1,246 @@
> [...]
> +</programlisting>
> +
> + </section>
> + <section xml:id="sec-gnome-gdm">
> +  <title>GDM</title>
> +
> +  <para>
> +   If you want to use GNOME wayland and NVidia you need to enable:

It was nVidia in the past but the capitalization moved :smile: 

```suggestion
   If you want to use GNOME Wayland session on Nvidia hardware you need to enable:
```
