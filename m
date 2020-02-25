From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rl-2003: mention python driver
Date: Tue, 25 Feb 2020 07:03:30 +0000
Message-ID: <80848.rc383691030@nixpkgs.nixlore.dev>
In-Reply-To: <80848.patch.a435d41af5ca@nixpkgs.nixlore.dev>
References: <80848@nixpkgs.nixlore.dev> <80848.patch.a435d41af5ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80848#discussion_r383691030
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2003.xml b/nixos/doc/manual/release-notes/rl-2003.xml
> @@ -75,6 +75,24 @@ services.xserver.displayManager.defaultSession = "xfce+icewm";
> [...]
> +     collaboration of Julian Stecklina <link xlink:href="https://github.com/blitz">(@blitz)</link> and
> +     Jana Traue <link xlink:href="https://github.com/jtraue">@jtraue</link>. All documentation has been updated to use this
> +     testing driver, and a total of [how_many_tests_were_ported] were ported. In 20.09 the Perl driver implementation,
> +     <filename>make-test.nix</filename>, is slated for removal. This should give users of the NixOS integration framework
> +     a transitory period to rewrite their tests to use the Python implementation. Users of the Perl driver will see
> +     this warning everytime they use it:
> +<screen>
> +<prompt>$ </prompt>warning: Perl VM tests are deprecated and will be removed for 20.09.

This is weird, why is there an output after propmt?
