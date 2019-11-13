From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos boot doc: document boot.debug1devices
Date: Wed, 13 Nov 2019 16:37:23 +0000
Message-ID: <73350.rc345868180@nixpkgs.nixlore.dev>
In-Reply-To: <73350.patch.3202f6446566@nixpkgs.nixlore.dev>
References: <73350@nixpkgs.nixlore.dev> <73350.patch.3202f6446566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73350#discussion_r345868180
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/administration/boot-problems.xml b/nixos/doc/manual/administration/boot-problems.xml
> @@ -38,6 +38,17 @@
> [...]
>     </varlistentry>
> +   <varlistentry>
> +    <term>
> +     <literal>boot.debug1devices</literal>
> +    </term>
> +    <listitem>
> +     <para>
> +      Like <literal>boot.debug1</literal>, but with some more devices loaded.

```suggestion
      Like <literal>boot.debug1</literal>, but runs stage1 until kernel modules are loaded and device nodes are created.
```
