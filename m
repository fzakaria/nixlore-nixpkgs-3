From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: add GNOME
Date: Tue, 03 Sep 2019 03:55:23 +0000
Message-ID: <43150.rc320083462@nixpkgs.nixlore.dev>
In-Reply-To: <43150.patch.463377597b6b@nixpkgs.nixlore.dev>
References: <43150@nixpkgs.nixlore.dev> <43150.patch.463377597b6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43150#discussion_r320083462
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/gnome.xml b/doc/languages-frameworks/gnome.xml
> @@ -0,0 +1,211 @@
> [...]
> +     </para>
> +    </listitem>
> +    <listitem>
> +     <para>
> +      <package>glib</package> setup hook will populate
> +      <envar>GSETTINGS_SCHEMAS_PATH</envar> and then
> +      <package>wrapGAppsHook</package> will append it to
> +      <envar>XDG_DATA_DIR</envar>.

```suggestion
      <envar>XDG_DATA_DIRS</envar>.
```
