From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Harmonize Gnome3 Defaults
Date: Tue, 03 Sep 2019 21:13:35 +0000
Message-ID: <67522.rc320481049@nixpkgs.nixlore.dev>
In-Reply-To: <67522.rc319736617@nixpkgs.nixlore.dev>
References: <67522@nixpkgs.nixlore.dev> <67522.rc319736617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67522#discussion_r320481049
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1909.xml b/nixos/doc/manual/release-notes/rl-1909.xml
> @@ -57,6 +57,64 @@
> [...]
>     </listitem>
> +   <listitem>
> +    <para>
> +      The GNOME 3 desktop manager module sports an interface to enable/disable core services, applications, and optional GNOME packages
> +      like games.
> +      <itemizedlist>
> +      <para>This can be achieved with the following options which the desktop manager default enables</para>
> +      <listitem><para><link linkend="opt-services.gnome3.core-os-services.enable"><literal>services.gnome3.core-os-services.enable</literal></link></para></listitem>

Does not `<xref linkend="opt-services.gnome3.core-os-services.enable"/>`
