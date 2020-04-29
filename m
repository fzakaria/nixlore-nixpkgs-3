From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gnome3: add docs
Date: Wed, 29 Apr 2020 06:02:21 +0000
Message-ID: <86288.rc417083741@nixpkgs.nixlore.dev>
In-Reply-To: <86288@nixpkgs.nixlore.dev>
References: <86288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86288#discussion_r417083741
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome3.xml b/nixos/modules/services/x11/desktop-managers/gnome3.xml
> @@ -0,0 +1,246 @@
> [...]
> +  </para>
> + </section>
> +
> + <section xml:id="sec-gnome-shell-extensions">
> +  <title>Shell Extensions</title>
> +
> +  <para>
> +   All shell extensions are packaged under the <literal>gnomeExtensions</literal> attribute.

:woman_shrugging: Some packages elsewhere also contain extensions as their part (`gnome3.gpaste` comes to mind).
