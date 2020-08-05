From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Freeform modules
Date: Wed, 05 Aug 2020 10:30:37 +0000
Message-ID: <82743.rc465629285@nixpkgs.nixlore.dev>
In-Reply-To: <82743.patch.25d75155f39d@nixpkgs.nixlore.dev>
References: <82743@nixpkgs.nixlore.dev> <82743.patch.25d75155f39d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82743#discussion_r465629285
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/settings-options.xml b/nixos/doc/manual/development/settings-options.xml
> @@ -167,13 +167,51 @@ in {
> [...]
>    };
>  }
>  </programlisting>
>     </example>
> +   <section xml:id="sec-settings-attrs-options">
> +    <title>Option declarations for attributes</title>
> +    <para>
> +     It can be very valuable to declare options for a subset of <literal>settings</literal> attributes in order to check their type and show their documentation in the manual. This can be done using <xref linkend='sec-freeform-modules'/>.

```suggestion
     Some <literal>settings</literal> attributes may deserve some extra care. They may need a different type, default or merging behavior, or they are essential options that should show their documentation in the manual. This can be done using <xref linkend='sec-freeform-modules'/>.
```
