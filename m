From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Harmonize Gnome3 Defaults
Date: Sat, 31 Aug 2019 21:19:36 +0000
Message-ID: <67522.rc319736623@nixpkgs.nixlore.dev>
In-Reply-To: <67522.patch.266db0820ef4@nixpkgs.nixlore.dev>
References: <67522@nixpkgs.nixlore.dev> <67522.patch.266db0820ef4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67522#discussion_r319736623
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1909.xml b/nixos/doc/manual/release-notes/rl-1909.xml
> @@ -57,6 +57,64 @@
> [...]
>      </para>
>     </listitem>
> +   <listitem>
> +    <para>
> +      The GNOME 3 desktop manager module sports an interface to enable/disable core services, applications, and optional GNOME packages
> +      like games.
> +      <itemizedlist>
> +      <para>This can be achieved with the following options which the desktop manager default enables</para>

Games are not on by default, are they?
