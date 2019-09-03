From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: add GNOME
Date: Tue, 03 Sep 2019 03:11:13 +0000
Message-ID: <43150.rc320077910@nixpkgs.nixlore.dev>
In-Reply-To: <43150.patch.463377597b6b@nixpkgs.nixlore.dev>
References: <43150@nixpkgs.nixlore.dev> <43150.patch.463377597b6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43150#discussion_r320077910
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/gnome.xml b/doc/languages-frameworks/gnome.xml
> @@ -0,0 +1,211 @@
> [...]
> +      <envar>GSETTINGS_SCHEMAS_PATH</envar> and then
> +      <package>wrapGAppsHook</package> will append it to
> +      <envar>XDG_DATA_DIR</envar>.
> +     </para>
> +    </listitem>
> +    <listitem>
> +     <para>
> +      <package>gnome3.dconf.lib</package> is a dependency of

Should we move this out of `gnome3`?
