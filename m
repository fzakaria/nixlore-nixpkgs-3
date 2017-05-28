From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs doc: version convention for pre-releases
Date: Sun, 28 May 2017 10:23:10 +0000
Message-ID: <26173.rc118837933@nixpkgs.nixlore.dev>
In-Reply-To: <26173.patch.8cc02b4ed635@nixpkgs.nixlore.dev>
References: <26173@nixpkgs.nixlore.dev> <26173.patch.8cc02b4ed635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26173#discussion_r118837933
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/coding-conventions.xml b/doc/coding-conventions.xml
> @@ -254,10 +254,13 @@ bound to the variable name <varname>e2fsprogs</varname> in
> [...]
> -  the version part of the name <emphasis>must</emphasis> be the date of that
> +  the version part of the name should be the date of that
>    (fetched) commit. The date must be in <literal>"YYYY-MM-DD"</literal> format.
> -  Also append <literal>"unstable"</literal> to the name - e.g.,
> -  <literal>"pkgname-unstable-2014-09-23"</literal>.</para></listitem>
> +  Also append <literal>"unstable"</literal> to the name — e.g.,
> +  <literal>"pkgname-unstable-2014-09-23"</literal>.
> +  If the package is a pre-release snapshot, the version can reflect this instead

How do you know the next version number, if you are not the maintainer of the project?
