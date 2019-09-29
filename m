From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] installer: autorun xserver in graphical media
Date: Sun, 29 Sep 2019 00:18:41 +0000
Message-ID: <46997.rc329331964@nixpkgs.nixlore.dev>
In-Reply-To: <46997.patch.159b12bee7a9@nixpkgs.nixlore.dev>
References: <46997@nixpkgs.nixlore.dev> <46997.patch.159b12bee7a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46997#discussion_r329331964
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2003.xml b/nixos/doc/manual/release-notes/rl-2003.xml
> @@ -23,6 +23,14 @@
> [...]
>      </para>
>     </listitem>
> +   <listitem>
> +    <para>
> +      The graphical installer image starts the graphical session automatically.
> +      Before you'd be greeted by a tty and asked to enter <command>systemectl start display-manager</command>.
> +      It's still possible to disable the display-manager from running by selecting the <literal>Disable display-manager</literal>
> +      quirk in GRUB.

```suggestion
      quirk in the boot menu.
```

GRUB is an implementation detail; though unlikely some users may not know what a GRUB is.
