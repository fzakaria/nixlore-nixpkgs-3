From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hunspellDict.fr-any: Link `fr-moderne.dic` to `fr_FR.dic`
Date: Fri, 26 Oct 2018 09:25:58 +0000
Message-ID: <47153.rc228460987@nixpkgs.nixlore.dev>
In-Reply-To: <47153@nixpkgs.nixlore.dev>
References: <47153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47153#discussion_r228460987
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1903.xml b/nixos/doc/manual/release-notes/rl-1903.xml
> @@ -51,7 +51,10 @@
> 
>    <itemizedlist>
>     <listitem>
> -    <para />
> +    <para>
> +      The <literal>hunspellDicts.fr-any</literal> dictionary now ships with <literal>fr_FR.{aff,dic}</literal>
> +      which is linked to <literal>fr-toutesvariantes.{aff,dic}</literal>.

Unless I missed something, this should be fr-moderne
