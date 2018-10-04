From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Manual: reviews partitioning steps
Date: Thu, 04 Oct 2018 01:02:09 +0000
Message-ID: <47697.rc222512289@nixpkgs.nixlore.dev>
In-Reply-To: <47697.patch.6cfbf403ca32@nixpkgs.nixlore.dev>
References: <47697@nixpkgs.nixlore.dev> <47697.patch.6cfbf403ca32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47697#discussion_r222512289
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.xml b/nixos/doc/manual/installation/installing.xml
> @@ -4,119 +4,213 @@
> [...]
> +<screen language="commands"># parted /dev/sda -- mklabel msdos</screen>
> +      </para>
> +     </listitem>
> +     <listitem>
> +      <para>
> +       Add a <emphasis>swap</emphasis> partition. The size required will vary
> +       according to needs, here a 8GiB one is created.
> +<screen language="commands"># parted /dev/sda -- mkpart primary linux-swap 1M 8GiB</screen>

Are the `<screen>` tags indented correctly?
