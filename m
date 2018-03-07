From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos doc: document the installation process from other distros as well as NIXOS_LUSTRATE
Date: Wed, 07 Mar 2018 01:28:17 +0000
Message-ID: <36272.rc172716737@nixpkgs.nixlore.dev>
In-Reply-To: <36272.rc172164950@nixpkgs.nixlore.dev>
References: <36272@nixpkgs.nixlore.dev> <36272.rc172164950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36272#discussion_r172716737
X-GitHub-Login: obadz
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

So this is kind of like the fact that we can easily deploy a cloud-based NixOS VM with a one-liner, but installing a desktop takes a few more steps. Similarly, a script that wipes out your existing distro and replace it by NixOS on a desktop is probably not that useful.

That's not to say there aren't a few steps that could be fused into a script but I think the majority of the steps need to be exposed individually.
