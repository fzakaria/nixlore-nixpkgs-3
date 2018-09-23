From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Deprecate `overrideScope` in lieu of `overrideScope'` taking arguments in the conventional order
Date: Sun, 23 Sep 2018 18:51:38 +0000
Message-ID: <47238.rc219707900@nixpkgs.nixlore.dev>
In-Reply-To: <47238.rc219707478@nixpkgs.nixlore.dev>
References: <47238@nixpkgs.nixlore.dev> <47238.rc219707478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47238#discussion_r219707900
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1809.xml b/nixos/doc/manual/release-notes/rl-1809.xml
> @@ -247,6 +247,28 @@ $ nix-instantiate -E '(import &lt;nixpkgsunstable&gt; {}).gitFull'
> [...]
> +     <varname>makeScope</varname> today include
> +     <varname>emacsPackagesNg</varname>, <varname>q5*</varname>, and most
> +     desktop enironments' package sets such as <varname>gnome3</varname>, KDE
> +     and <varname>plasma5</varname>, <varname>xfce4-13</varname>, and
> +     <varname>deepin</varname>. If you use any of these package sets and
> +     experience problems, please check your local configuration for any
> +     overrides / overlays and make sure they are now in the conventional
> +     <literal>self: super: { … }</literal> form.

How do you like the order now?
