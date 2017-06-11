From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use RFC 2119 convention to describe package naming convention
Date: Sun, 11 Jun 2017 12:08:51 +0000
Message-ID: <26513.rc121279747@nixpkgs.nixlore.dev>
In-Reply-To: <26513.patch.febadf8ddb40@nixpkgs.nixlore.dev>
References: <26513@nixpkgs.nixlore.dev> <26513.patch.febadf8ddb40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26513#discussion_r121279747
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/coding-conventions.xml b/doc/coding-conventions.xml
> @@ -244,30 +248,29 @@ bound to the variable name <varname>e2fsprogs</varname> in
> [...]
>    <varname>http_parser</varname>.</para></listitem>
> 
>    <listitem><para>If there are multiple versions of a package, this
> -  should be reflected in the variable names in
> +  SHOULD be reflected in the variable names in
>    <filename>all-packages.nix</filename>,
>    e.g. <varname>json-c-0-9</varname> and <varname>json-c-0-11</varname>.
>    If there is an obvious “default” version, make an attribute like

I think this can be more sharply stated as "if there is a version used by the majority/supermajority of the packages, make an attribute like...".
