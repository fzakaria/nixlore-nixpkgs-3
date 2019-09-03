From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: add GNOME
Date: Tue, 03 Sep 2019 03:11:40 +0000
Message-ID: <43150.rc320077964@nixpkgs.nixlore.dev>
In-Reply-To: <43150.patch.463377597b6b@nixpkgs.nixlore.dev>
References: <43150@nixpkgs.nixlore.dev> <43150.patch.463377597b6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43150#discussion_r320077964
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/gnome.xml b/doc/languages-frameworks/gnome.xml
> @@ -0,0 +1,211 @@
> [...]
> +      <filename>share</filename> directory to <envar>XDG_DATA_DIR</envar>.
> +     </para>
> +    </listitem>
> +    <listitem>
> +     <para>
> +      <package>glib</package> setup hook will populate
> +      <envar>GSETTINGS_SCHEMAS_PATH</envar> and then
> +      <package>wrapGAppsHook</package> will append it to

```suggestion
      <package>wrapGAppsHook</package> will prepend it to
```
