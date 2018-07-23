From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Skarnet software: Rename attributes & split outputs
Date: Mon, 23 Jul 2018 15:00:51 +0000
Message-ID: <43980.rc204435097@nixpkgs.nixlore.dev>
In-Reply-To: <43980.patch.7f6716e6de97@nixpkgs.nixlore.dev>
References: <43980@nixpkgs.nixlore.dev> <43980.patch.7f6716e6de97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43980#discussion_r204435097
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1809.xml b/nixos/doc/manual/release-notes/rl-1809.xml
> @@ -362,6 +362,15 @@ inherit (pkgs.nixos {
> [...]
>     </listitem>
> +   <listitem>
> +    <para>
> +      <varname>s6Dns</varname>, <varname>s6Networking</varname>,
> +      <varname>s6LinuxUtils</varname> and <varname>s6PortableUtils</varname>
> +      renamed to
> +      <varname>s6-dns</varname>, <varname>s6-networking</varname>,
> +      <varname>s6-linux-utils</varname> and <varname>s6-portable-utils</varname> respectively.

Should be `pkgs/top-level/aliases.nix` not more intuitive then reading release notes?
