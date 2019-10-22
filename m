From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add documentation for booting ISO image via grub
Date: Tue, 22 Oct 2019 18:53:32 +0000
Message-ID: <70859.rc337692206@nixpkgs.nixlore.dev>
In-Reply-To: <70859.patch.0f72b0890089@nixpkgs.nixlore.dev>
References: <70859@nixpkgs.nixlore.dev> <70859.patch.0f72b0890089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70859#discussion_r337692206
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing-loopback.xml b/nixos/doc/manual/installation/installing-loopback.xml
> @@ -0,0 +1,25 @@
> [...]
> + <title>Booting from ISO on disk via grub</title>
> +
> + <para>
> +  For systems without CD drive, the NixOS live CD can be booted directly via grub.
> +  Place the ISO image on your boot partition in a <literal>iso</literal> sub-directory, e.g. <literal>/boot/iso</literal>.
> +  Source the <literal>autoiso.cfg</literal> from <literal>/docs</literal> of the <literal>grub</literal> package.
> +  You can also get it from <link xlink:href="https://git.savannah.gnu.org/gitweb/?p=grub.git;a=blob_plain;f=docs/autoiso.cfg;hb=HEAD">https://git.savannah.gnu.org/gitweb/?p=grub.git;a=blob_plain;f=docs/autoiso.cfg;hb=HEAD</link>.
> +  and it will be detected by https://github.com/rhboot/grub2/blob/master/docs/autoiso.cfg, when you source it in your <literal>grub.cfg</literal> or <literal>custom.cfg</literal>.

would be nice if https://github.com/rhboot/grub2/blob/master/docs/autoiso.cfg is a link
