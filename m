From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dockerTools: document extraCommands, increase layers
Date: Tue, 13 Aug 2019 03:22:44 +0000
Message-ID: <66543.rc313206892@nixpkgs.nixlore.dev>
In-Reply-To: <66543.patch.abf82a18fb22@nixpkgs.nixlore.dev>
References: <66543@nixpkgs.nixlore.dev> <66543.patch.abf82a18fb22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66543#discussion_r313206892
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/functions/dockertools.xml b/doc/functions/dockertools.xml
> @@ -312,7 +312,23 @@ hello        latest   de2bf4786de6   About a minute ago   25.2MB
> [...]
> +   </varlistentry>
> +   <varlistentry>
> +    <term>
> +     <varname>extraCommands</varname> <emphasis>optional</emphasis>
> +    </term>
> +    <listitem>
> +     <para>
> +       Commands to run while building the final layer, without access

```suggestion
       Shell commands to run while building the final layer, without access
```
