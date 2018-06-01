From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fixes doc auto-formatting oopsies
Date: Fri, 01 Jun 2018 13:38:18 +0000
Message-ID: <41342.rc192398381@nixpkgs.nixlore.dev>
In-Reply-To: <41342.patch.a45edd9024b8@nixpkgs.nixlore.dev>
References: <41342@nixpkgs.nixlore.dev> <41342.patch.a45edd9024b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41342#discussion_r192398381
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/coding-conventions.xml b/doc/coding-conventions.xml
> @@ -653,15 +727,19 @@ args.stdenv.mkDerivation (args // {
> [...]
>      <varlistentry>
> -     <term>Else:</term>
> +     <term>
> +      Else:
> +     </term>
>       <listitem>
>        <para>
>         <filename>misc</filename>

I sort of think none of these should be `<term>`. What do you think?
