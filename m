From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/fontconfig: Allow setting default emoji font
Date: Sat, 31 Aug 2019 21:25:26 +0000
Message-ID: <67667.rc319736708@nixpkgs.nixlore.dev>
In-Reply-To: <67667.patch.fcec3ff0dcb3@nixpkgs.nixlore.dev>
References: <67667@nixpkgs.nixlore.dev> <67667.patch.fcec3ff0dcb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67667#discussion_r319736708
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1909.xml b/nixos/doc/manual/release-notes/rl-1909.xml
> @@ -591,6 +591,26 @@
> [...]
>     </listitem>
> +   <listitem>
> +    <para>
> +     Using <option>fonts.enableDefaultFonts</option> adds a default emoji font <literal>noto-fonts-emoji</literal>.
> +     <itemizedlist>
> +      <para>Users of the following options will have this enabled by default:</para>
> +      <listitem>
> +       <para><option>services.xserver.enable</option></para>

Is not this option enabled by GNOME and other DEs? Maybe point that out.
