From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Nixpkgs documentation additions for 19.03
Date: Sun, 27 Jan 2019 11:45:50 +0000
Message-ID: <54659.rc251232414@nixpkgs.nixlore.dev>
In-Reply-To: <54659.patch.d7b62cb601b4@nixpkgs.nixlore.dev>
References: <54659@nixpkgs.nixlore.dev> <54659.patch.d7b62cb601b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54659#discussion_r251232414
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv.xml b/doc/stdenv.xml
> @@ -2192,10 +2192,128 @@ addEnvHooks "$hostOffset" myBashFunction
> [...]
> +     <term>
> +      <literal>compress-man-pages.sh</literal>
> +     </term>
> +     <listitem>
> +       <para>
> +       This setup hook compresses any man pages that have been
> +       installed. The compression is done using the gzip program. This
> +       helps to reduce installed size of packages.

```suggestion
       helps to reduce the installed size of packages.
```
