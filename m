From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] module system: type merging for enum, nullOr and listOf
Date: Sat, 05 Nov 2016 20:42:08 +0000
Message-ID: <18380.rc86672881@nixpkgs.nixlore.dev>
In-Reply-To: <18380.patch.10bc213de092@nixpkgs.nixlore.dev>
References: <18380@nixpkgs.nixlore.dev> <18380.patch.10bc213de092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18380#discussion_r86672881
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1703.xml b/nixos/doc/manual/release-notes/rl-1703.xml
> @@ -75,7 +75,9 @@ following incompatible changes:</para>
> 
>  <itemizedlist>
>    <listitem>
> -    <para></para>
> +    <para>Module type system have a new extensible option types feature
> +      that allow to extend certain types through multiple modules files.

nit: to extend certain types, such as _enum_, through multiple option declarations of the same option across multiple modules.
