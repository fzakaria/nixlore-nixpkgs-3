From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] top-level: Create `pkgs{Build,Host,Target}{Build,Host,Target}`
Date: Mon, 25 Mar 2019 20:35:25 +0000
Message-ID: <57611.rc268839151@nixpkgs.nixlore.dev>
In-Reply-To: <57611.patch.8ba4db0f11f7@nixpkgs.nixlore.dev>
References: <57611@nixpkgs.nixlore.dev> <57611.patch.8ba4db0f11f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57611#discussion_r268839151
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/cross-compilation.xml b/doc/cross-compilation.xml
> @@ -450,21 +477,202 @@ nix-build &lt;nixpkgs&gt; --arg crossSystem '{ config = "&lt;arch&gt;-&lt;os&gt;
> [...]
> -    <literal>host = target</literal>, with build platform the same or not based
> -    on whether one was using its <literal>.nativeDrv</literal> or
> -    <literal>.crossDrv</literal>. This ugliness will disappear soon.
> +    The categorizes of dependencies developed in
> +    <xref
> +    linkend="ssec-cross-dependency-categorization"/> are specified as
> +    lists of derivations given to <varname>mkDerivation</varname>, as
> +    documented in <xref linkend="ssec-stdenv-dependencies"/>. In short, the

```suggestion
    documented in <xref linkend="ssec-stdenv-dependencies"/>. In short,
```
