From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rl-2003: mention python driver
Date: Wed, 26 Feb 2020 02:17:33 +0000
Message-ID: <80848.rc384240963@nixpkgs.nixlore.dev>
In-Reply-To: <80848.rc383691796@nixpkgs.nixlore.dev>
References: <80848@nixpkgs.nixlore.dev> <80848.rc383691796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80848#discussion_r384240963
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2003.xml b/nixos/doc/manual/release-notes/rl-2003.xml
> @@ -75,6 +75,24 @@ services.xserver.displayManager.defaultSession = "xfce+icewm";
> [...]
>     </listitem>
> +   <listitem>
> +    <para>
> +     The testing driver implementation in NixOS is now in Python <filename>make-test-python.nix</filename>.
> +     This was done by Jacek Galowicz <link xlink:href="https://github.com/tfc">(@tfc)</link>, and with the
> +     collaboration of Julian Stecklina <link xlink:href="https://github.com/blitz">(@blitz)</link> and
> +     Jana Traue <link xlink:href="https://github.com/jtraue">@jtraue</link>. All documentation has been updated to use this
> +     testing driver, and a total of [how_many_tests_were_ported] were ported. In 20.09 the Perl driver implementation,

I believe it was agreed widely that 20.09 was when it was going to be removed.
If anyone really needs it after that, or they having interest in the driver, they need to communicate this. The community has no incentive to keep it past 6 more months.
