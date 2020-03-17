From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] [WIP] PHP: Make the default package more sane
Date: Tue, 17 Mar 2020 19:17:19 +0000
Message-ID: <82794.rc393912901@nixpkgs.nixlore.dev>
In-Reply-To: <82794.rc393905794@nixpkgs.nixlore.dev>
References: <82794@nixpkgs.nixlore.dev> <82794.rc393905794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82794#discussion_r393912901
X-GitHub-Login: etu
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

I wouldn't know, I'm not very familiar with docbook. I was reading previous releasenotes to find good examples. And I think it is based on the firejail entry here: https://nixos.org/nixos/manual/release-notes.html#sec-release-18.09-highlights
