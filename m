From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Doc clean up
Date: Mon, 19 Nov 2018 14:26:57 +0000
Message-ID: <50674.rc234637223@nixpkgs.nixlore.dev>
In-Reply-To: <50674.patch.c2e6a4362a5d@nixpkgs.nixlore.dev>
References: <50674@nixpkgs.nixlore.dev> <50674.patch.c2e6a4362a5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50674#discussion_r234637223
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/cross-compilation.xml b/doc/cross-compilation.xml
> @@ -134,10 +134,12 @@
>       <listitem>
>        <para>
>         This is a two-component shorthand for the platform. Examples of this
> -       would be "x86_64-darwin" and "i686-linux"; see
> -       <literal>lib.systems.doubles</literal> for more. This format isn't very
> -       standard, but has built-in support in Nix, such as the
> -       <varname>builtins.currentSystem</varname> impure string.
> +       would be <literal>x86_64-darwin</literal> and

The quotes do add value: the doubles *are* string values. Not names that refer to some attribute for example. Please add them back in.
