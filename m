From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fixes doc auto-formatting oopsies
Date: Fri, 01 Jun 2018 13:41:25 +0000
Message-ID: <41342.rc192399254@nixpkgs.nixlore.dev>
In-Reply-To: <41342.patch.a45edd9024b8@nixpkgs.nixlore.dev>
References: <41342@nixpkgs.nixlore.dev> <41342.patch.a45edd9024b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41342#discussion_r192399254
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/package-notes.xml b/doc/package-notes.xml
> @@ -462,7 +466,9 @@ packageOverrides = pkgs: {
>        </listitem>
>       </varlistentry>
>       <varlistentry>
> -      <term>Java</term>
> +      <term>
> +       Java
> +      </term>

I think none of these should be `<term>`s too
