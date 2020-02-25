From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rl-2003: mention python driver
Date: Tue, 25 Feb 2020 07:05:12 +0000
Message-ID: <80848.rc383691500@nixpkgs.nixlore.dev>
In-Reply-To: <80848.patch.a435d41af5ca@nixpkgs.nixlore.dev>
References: <80848@nixpkgs.nixlore.dev> <80848.patch.a435d41af5ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80848#discussion_r383691500
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2003.xml b/nixos/doc/manual/release-notes/rl-2003.xml
> @@ -75,6 +75,24 @@ services.xserver.displayManager.defaultSession = "xfce+icewm";
> [...]
>      </para>
>     </listitem>
> +   <listitem>
> +    <para>
> +     The testing driver implementation in NixOS is now in Python <filename>make-test-python.nix</filename>.
> +     This was done by Jacek Galowicz <link xlink:href="https://github.com/tfc">(@tfc)</link>, and with the
> +     collaboration of Julian Stecklina <link xlink:href="https://github.com/blitz">(@blitz)</link> and
> +     Jana Traue <link xlink:href="https://github.com/jtraue">@jtraue</link>. All documentation has been updated to use this

```suggestion
     Jana Traue (<link xlink:href="https://github.com/jtraue">@jtraue</link>). All documentation has been updated to use this
```
