From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos doc: document the installation process from other distros as well as NIXOS_LUSTRATE
Date: Mon, 05 Mar 2018 12:00:11 +0000
Message-ID: <36272.rc172164950@nixpkgs.nixlore.dev>
In-Reply-To: <36272.patch.7af0aa846ee3@nixpkgs.nixlore.dev>
References: <36272@nixpkgs.nixlore.dev> <36272.patch.7af0aa846ee3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36272#discussion_r172164950
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing-from-other-distro.xml b/nixos/doc/manual/installation/installing-from-other-distro.xml
> @@ -0,0 +1,297 @@
> [...]
> +                the old distribution:</para>
> +
> +            <screen>sudo rm -rf /old-root</screen>
> +        </listitem>
> +
> +        <listitem>
> +            <para>It's also worth noting that this whole process can be
> +                automated. This is especially useful for Cloud VMs, where

If it can be automated, then isn't it better to do that, rather than document how people can do it manually (and probably make mistakes)?
