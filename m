From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos manual: Adds some examples of how to use fdisk.
Date: Wed, 01 Nov 2017 03:36:59 +0000
Message-ID: <31068.rc148176567@nixpkgs.nixlore.dev>
In-Reply-To: <31068.patch.0cf74190a958@nixpkgs.nixlore.dev>
References: <31068@nixpkgs.nixlore.dev> <31068.patch.0cf74190a958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31068#discussion_r148176567
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.xml b/nixos/doc/manual/installation/installing.xml
> @@ -247,10 +329,34 @@ drive (here <filename>/dev/sda</filename>).  <xref linkend="ex-config"
> [...]
> +>        # <lineannotation>(press enter to accept the default)</lineannotation>
> +>        # <lineannotation>(press enter to accept the default and use the rest of the remaining space)</lineannotation>
> +> a      # <lineannotation>(make the partition bootable)</lineannotation>
> +> x      # <lineannotation>(enter expert mode)</lineannotation>
> +> f      # <lineannotation>(fix up the partition ordering)</lineannotation>
> +> r      # <lineannotation>(exit expert mode)</lineannotation>
> +> w      # <lineannotation>(write the partition table to disk and exit)</lineannotation>
>  # mkfs.ext4 -L nixos /dev/sda1

I'd put this on 2, although there's no official standard of where your root partition goes.
