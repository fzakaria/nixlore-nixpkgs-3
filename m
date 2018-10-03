From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Manual: reviews partitioning steps
Date: Wed, 03 Oct 2018 15:47:36 +0000
Message-ID: <47697.rc222364114@nixpkgs.nixlore.dev>
In-Reply-To: <47697.patch.6cfbf403ca32@nixpkgs.nixlore.dev>
References: <47697@nixpkgs.nixlore.dev> <47697.patch.6cfbf403ca32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47697#discussion_r222364114
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.xml b/nixos/doc/manual/installation/installing.xml
> @@ -4,119 +4,213 @@
> [...]
> +       Create a <emphasis>MBR</emphasis> partition table.
> +<screen language="commands"># parted /dev/sda -- mklabel msdos</screen>
> +      </para>
> +     </listitem>
> +     <listitem>
> +      <para>
> +       Add a <emphasis>swap</emphasis> partition. The size required will vary
> +       according to needs, here a 8GiB one is created.

As a new user I would wonder "according to what needs? What swap size do I need?" (In fact I still kind of wonder that and just do something in between 1x and 2x my RAM).
