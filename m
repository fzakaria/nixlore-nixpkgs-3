From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Freeform modules
Date: Wed, 05 Aug 2020 09:57:59 +0000
Message-ID: <82743.rc465612372@nixpkgs.nixlore.dev>
In-Reply-To: <82743.patch.25d75155f39d@nixpkgs.nixlore.dev>
References: <82743@nixpkgs.nixlore.dev> <82743.patch.25d75155f39d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82743#discussion_r465612372
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/freeform-modules.xml b/nixos/doc/manual/development/freeform-modules.xml
> @@ -0,0 +1,69 @@
> +<section xmlns="http://docbook.org/ns/docbook"
> +        xmlns:xlink="http://www.w3.org/1999/xlink"
> +        xmlns:xi="http://www.w3.org/2001/XInclude"
> +        version="5.0"
> +        xml:id="sec-freeform-modules">
> + <title>Freeform modules</title>
> + <para>
> +  Freeform modules allow you to define values for option paths that have not been declared explicitly. This can be used to add attribute-specific types to <literal>attrsOf</literal> options.

```suggestion
  Freeform modules allow you to define values for option paths that have not been declared explicitly. This can be used to add attribute-specific types to what would otherwise have to be <literal>attrsOf</literal> options in order to accept all attribute names.
```
