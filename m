From: "pille" <pille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add documentation for booting ISO image via grub
Date: Fri, 11 Oct 2019 12:55:17 +0000
Message-ID: <70859.rc333976275@nixpkgs.nixlore.dev>
In-Reply-To: <70859.rc333736148@nixpkgs.nixlore.dev>
References: <70859@nixpkgs.nixlore.dev> <70859.rc333736148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70859#discussion_r333976275
X-GitHub-Login: pille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing-loopback.xml b/nixos/doc/manual/installation/installing-loopback.xml
> @@ -0,0 +1,25 @@
> [...]
> +  Source the <literal>autoiso.cfg</literal> from <literal>/docs</literal> of the <literal>grub</literal> package.
> +  You can also get it from <link xlink:href="https://git.savannah.gnu.org/gitweb/?p=grub.git;a=blob_plain;f=docs/autoiso.cfg;hb=HEAD">https://git.savannah.gnu.org/gitweb/?p=grub.git;a=blob_plain;f=docs/autoiso.cfg;hb=HEAD</link>.
> +  and it will be detected by https://github.com/rhboot/grub2/blob/master/docs/autoiso.cfg, when you source it in your <literal>grub.cfg</literal> or <literal>custom.cfg</literal>.
> +
> +<screen>
> +<prompt>$ </prompt>cd /boot
> +<prompt>$ </prompt>mkdir -p iso; cd iso
> +<prompt>$ </prompt>wget https://releases.nixos.org/nixos/unstable/nixos-20.03pre196201.07d4df59626/nixos-graphical-20.03pre196201.07d4df59626-x86_64-linux.iso

this is just an example and i'd much rather have a generic name like `stable` instead of a certain release.
