From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos doc: document the installation process from other distros as well as NIXOS_LUSTRATE
Date: Wed, 07 Mar 2018 01:24:12 +0000
Message-ID: <36272.rc172716117@nixpkgs.nixlore.dev>
In-Reply-To: <36272.rc172164570@nixpkgs.nixlore.dev>
References: <36272@nixpkgs.nixlore.dev> <36272.rc172164570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36272#discussion_r172716117
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing-from-other-distro.xml b/nixos/doc/manual/installation/installing-from-other-distro.xml
> @@ -0,0 +1,297 @@
> [...]
> +                NixOS partition (the bootup scripts require its presence).</para>
> +
> +            <para><literal>/etc/NIXOS_LUSTRATE</literal> tells the NixOS bootup
> +                scripts to move <emphasis>everything</emphasis> that's in the
> +                root partition to <literal>/old-root</literal>. This will move
> +                your existing distribution out of the way in the very early
> +                stages of the NixOS bootup. There are exceptions (we do need to
> +                keep NixOS there after all), so the NixOS lustrate process will

Addressed in ee9a785
