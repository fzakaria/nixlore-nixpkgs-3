From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] installer: autorun xserver in graphical media
Date: Sun, 29 Sep 2019 00:18:02 +0000
Message-ID: <46997.rc329331949@nixpkgs.nixlore.dev>
In-Reply-To: <46997.patch.159b12bee7a9@nixpkgs.nixlore.dev>
References: <46997@nixpkgs.nixlore.dev> <46997.patch.159b12bee7a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46997#discussion_r329331949
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2003.xml b/nixos/doc/manual/release-notes/rl-2003.xml
> @@ -23,6 +23,14 @@
>       Support is planned until the end of October 2020, handing over to 20.09.
>      </para>
>     </listitem>
> +   <listitem>
> +    <para>
> +      The graphical installer image starts the graphical session automatically.
> +      Before you'd be greeted by a tty and asked to enter <command>systemectl start display-manager</command>.
> +      It's still possible to disable the display-manager from running by selecting the <literal>Disable display-manager</literal>

```suggestion
      It is now possible to disable the display-manager from running by selecting the <literal>Disable display-manager</literal>
```
