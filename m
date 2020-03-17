From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] [WIP] PHP: Make the default package more sane
Date: Tue, 17 Mar 2020 19:03:21 +0000
Message-ID: <82794.rc393905794@nixpkgs.nixlore.dev>
In-Reply-To: <82794.patch.57b200d48079@nixpkgs.nixlore.dev>
References: <82794@nixpkgs.nixlore.dev> <82794.patch.57b200d48079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82794#discussion_r393905794
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -86,6 +86,53 @@
> [...]
> +       that used to be enabled contain among other things database related extensions.
> +     </para>
> +     <para>
> +       Since this release we have an easy way to customize your PHP install to get
> +       additional extensions enabled. See following snippet to install a PHP with <literal>gd</literal>,
> +       <literal>pdo_mysql</literal> and <literal>pdo_pgsql</literal> added:
> +
> +       <programlisting>

Is this properly indented in the rendered manual? IIRC `<programlisting>`-tags are completely unindented in our docs.
