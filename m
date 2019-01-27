From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Nixpkgs documentation additions for 19.03
Date: Sun, 27 Jan 2019 11:37:24 +0000
Message-ID: <54659.rc251232098@nixpkgs.nixlore.dev>
In-Reply-To: <54659.patch.a376d624410b@nixpkgs.nixlore.dev>
References: <54659@nixpkgs.nixlore.dev> <54659.patch.a376d624410b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54659#discussion_r251232098
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/functions/trivial-builders.xml b/doc/functions/trivial-builders.xml
> @@ -0,0 +1,84 @@
> [...]
> +  <varlistentry>
> +   <term>
> +    <literal>runCommandCC</literal>
> +   </term>
> +   <listitem>
> +     <para>
> +       This works just like <literal>runCommand</literal>. The only
> +       difference is that it also provides a C compiler for your use.

```suggestion
       difference is that it also provides a C compiler in <literal>buildCommand</literal>'s environment.
```
