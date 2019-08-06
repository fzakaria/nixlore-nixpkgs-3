From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/stdenv: document meson variables
Date: Tue, 06 Aug 2019 02:00:02 +0000
Message-ID: <66147.rc310855553@nixpkgs.nixlore.dev>
In-Reply-To: <66147.patch.cd518845e2ca@nixpkgs.nixlore.dev>
References: <66147@nixpkgs.nixlore.dev> <66147.patch.cd518845e2ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66147#discussion_r310855553
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv.xml b/doc/stdenv.xml
> @@ -2755,17 +2755,88 @@ nativeBuildInputs = [ breakpointHook ];
> [...]
> +       </varlistentry>
> +       <varlistentry>
> +        <term>
> +         <varname>crossMesonFlags</varname>
> +        </term>
> +        <listitem>
> +         <para>
> +          Controls the flags passed to Meson for cross compilation.

I don't actually see this being used in nixpkgs ever...
