From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use https addresses where possible
Date: Sun, 29 Oct 2017 07:11:05 +0000
Message-ID: <30906.rc147572418@nixpkgs.nixlore.dev>
In-Reply-To: <30906.r72689128@nixpkgs.nixlore.dev>
References: <30906@nixpkgs.nixlore.dev> <30906.r72689128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30906#discussion_r147572418
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/meta.xml b/doc/meta.xml
> @@ -122,13 +122,13 @@ meta-attributes</title>
> [...]
>    <varlistentry>
>      <term><varname>downloadPage</varname></term>
>      <listitem><para>The page where a link to the current version can be found.  Example:
> -    <literal>http://ftp.gnu.org/gnu/hello/</literal></para></listitem>
> +    <literal>https://ftp.gnu.org/gnu/hello/</literal></para></listitem>
>    </varlistentry>
> 
>    <varlistentry>

this file looks good.
