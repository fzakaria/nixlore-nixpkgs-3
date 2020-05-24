From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] rustPlatform: increase build-speed of `checkPhase` for rust-packages
Date: Sun, 24 May 2020 17:27:58 +0000
Message-ID: <82342.rc429657906@nixpkgs.nixlore.dev>
In-Reply-To: <82342.patch.59e8e7a129c1@nixpkgs.nixlore.dev>
References: <82342@nixpkgs.nixlore.dev> <82342.patch.59e8e7a129c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82342#discussion_r429657906
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -354,9 +354,21 @@ php.override {
> [...]
> -   </para>
> +    <para>
> +      The default output of <literal>buildGoPackage</literal> is now <literal>$out</literal> instead of <literal>$bin</literal>.
> +    </para>
> +   </listitem>
> +   <listitem>
> +    <para>
> +     Packages built using <literal>buildRustPackage</literal> now use the <literal>release</literal>

```suggestion
     Packages built using <literal>buildRustPackage</literal> now use <literal>release</literal>
```
