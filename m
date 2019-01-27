From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Nixpkgs documentation additions for 19.03
Date: Sun, 27 Jan 2019 11:45:29 +0000
Message-ID: <54659.rc251232398@nixpkgs.nixlore.dev>
In-Reply-To: <54659.patch.d7b62cb601b4@nixpkgs.nixlore.dev>
References: <54659@nixpkgs.nixlore.dev> <54659.patch.d7b62cb601b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54659#discussion_r251232398
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv.xml b/doc/stdenv.xml
> @@ -2192,10 +2192,128 @@ addEnvHooks "$hostOffset" myBashFunction
> [...]
> +      <literal>move-docs.sh</literal>
> +     </term>
> +     <listitem>
> +       <para>
> +       This setup hook moves any installed documentation to the
> +       <literal>/share</literal> subdirectory directory. This includes
> +       the man, doc and info directories. This is needed for legacy
> +       programs that do not know use the share subdirectory.

```suggestion
       programs that do not know how to use the <literal>share</literal> subdirectory.
```
