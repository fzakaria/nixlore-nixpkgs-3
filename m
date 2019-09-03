From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: add GNOME
Date: Tue, 03 Sep 2019 03:16:38 +0000
Message-ID: <43150.rc320078591@nixpkgs.nixlore.dev>
In-Reply-To: <43150.patch.463377597b6b@nixpkgs.nixlore.dev>
References: <43150@nixpkgs.nixlore.dev> <43150.patch.463377597b6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43150#discussion_r320078591
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/gnome.xml b/doc/languages-frameworks/gnome.xml
> @@ -0,0 +1,211 @@
> [...]
> +     </para>
> +    </listitem>
> +   </itemizedlist>
> +  </para>
> +
> +  <para>
> +   You can also pass additional arguments to <literal>makeWrapper</literal>
> +   using <literal>gappsWrapperArgs</literal>:

Emphasize that this should happen in `preFixup`.
