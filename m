From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: Make the default package more sane [v3]
Date: Wed, 01 Apr 2020 16:18:36 +0000
Message-ID: <83896.rc401740934@nixpkgs.nixlore.dev>
In-Reply-To: <83896.rc401681643@nixpkgs.nixlore.dev>
References: <83896@nixpkgs.nixlore.dev> <83896.rc401681643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83896#discussion_r401740934
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -125,6 +125,71 @@
> [...]
> +     <para>
> +       Since we have a smaller base package that we base the main <literal>php</literal> on a
> +       smaller base package we've decided to remove a big bunch of options to make the main
> +       PHP derivation much easier to work with.
> +
> +       <itemizedlist>
> +         <title>PHP <literal>config</literal> flags that we don't read anymore:</title>
> +         <listitem><para><literal>config.php.argon2</literal></para></listitem>

They are needed, I've just tried to remove the `para` block and then the manual doesn't build anymore :-)
