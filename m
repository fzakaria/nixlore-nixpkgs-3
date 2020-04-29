From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gnome3: add docs
Date: Wed, 29 Apr 2020 17:33:16 +0000
Message-ID: <86288.rc417490285@nixpkgs.nixlore.dev>
In-Reply-To: <86288@nixpkgs.nixlore.dev>
References: <86288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86288#discussion_r417490285
X-GitHub-Login: worldofpeace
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

```suggestion
   All shell extensions are packaged under the <literal>gnomeExtensions</literal> attribute.
   Some packages that include shell extensions, like <literal>gnome3.gpaste</literal>, don't
   have their extension decoupled under this attribute.
```
