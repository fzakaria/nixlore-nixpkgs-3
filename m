From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hunspellDict.fr-any: Link `fr-moderne.dic` to `fr_FR.dic`
Date: Fri, 26 Oct 2018 10:52:09 +0000
Message-ID: <47153.rc228484954@nixpkgs.nixlore.dev>
In-Reply-To: <47153.rc228460987@nixpkgs.nixlore.dev>
References: <47153@nixpkgs.nixlore.dev> <47153.rc228460987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47153#discussion_r228484954
X-GitHub-Login: Ma27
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

good catch, I forgot to update the release notes,thanks! :+1:
