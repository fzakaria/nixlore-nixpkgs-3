From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/types: Allow paths as submodule values
Date: Thu, 09 Jan 2020 14:17:37 +0000
Message-ID: <76861.rc364761206@nixpkgs.nixlore.dev>
In-Reply-To: <76861.patch.9d4b59b54949@nixpkgs.nixlore.dev>
References: <76861@nixpkgs.nixlore.dev> <76861.patch.9d4b59b54949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76861#discussion_r364761206
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2003.xml b/nixos/doc/manual/release-notes/rl-2003.xml
> @@ -391,6 +391,16 @@ users.users.me =
>       <link xlink:href="https://github.com/NixOS/nixpkgs/pull/63103">PR #63103</link>.
>      </para>
>     </listitem>
> +   <listitem>
> +    <para>
> +     For NixOS modules, the type <literal>types.submodule</literal> now supports

```suggestion
     For NixOS modules, the types <literal>types.submodule</literal> and <literal>types.submoduleWith</literal> now support
```
