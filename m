From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: Rudimentary documentation for Subversion-inside-Apache HTTP.
Date: Fri, 30 Oct 2020 17:39:54 +0000
Message-ID: <78168.rc515271735@nixpkgs.nixlore.dev>
In-Reply-To: <78168.patch.aaad9fd0daad@nixpkgs.nixlore.dev>
References: <78168@nixpkgs.nixlore.dev> <78168.patch.aaad9fd0daad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78168#discussion_r515271735
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/subversion.xml b/nixos/doc/manual/configuration/subversion.xml
> @@ -0,0 +1,133 @@
> [...]
> +   the <link
> +   xlink:href="http://svnbook.red-bean.com/en/1.7/svn-book.html#svn.serverconfig.httpd">the
> +   appropriate section of the Subversion book</link>.
> +   </para>
> +
> +   <para>To configure, include in
> +   <literal>/etc/nixos/configuration.nix</literal> code to activate
> +   Apache HTTP, setting <literal>services.httpd.adminAddr</literal>

`<xref linkend="opt-services.httpd.adminAddr" />` is actually better as then you'll be able to jump to the option's documentation and as soon as the option gets removed, the reference needs to be altered as well, so smaller risk of outdated documentation.
