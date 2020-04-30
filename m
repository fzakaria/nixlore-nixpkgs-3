From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/doc/releases: update the docs as promised
Date: Thu, 30 Apr 2020 00:49:49 +0000
Message-ID: <86368.rc417694976@nixpkgs.nixlore.dev>
In-Reply-To: <86368.patch.366fe0b700cd@nixpkgs.nixlore.dev>
References: <86368@nixpkgs.nixlore.dev> <86368.patch.366fe0b700cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86368#discussion_r417694976
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/releases.xml b/nixos/doc/manual/development/releases.xml
> @@ -180,76 +192,140 @@
> [...]
> +      <listitem>
> +       <para>
> +        Run <literal>./update.sh</literal> (this updates flake.lock to updated channel).
> +       </para>
> +      </listitem>
> +      <listitem>
> +       <para>
> +        <link xlink:href="https://github.com/NixOS/nixos-homepage/blob/a5626c71c03a2dd69086564e56f1a230a2bb177a/logo/nixos-logo-19.09-loris-lores.png">Add a compressed version of the NixOS logo for 19.09</link>.

IIRC, this was just some `convert` magic -- could this be documented? (I don't know who actually does this, but I imagine you do.)
