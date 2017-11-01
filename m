From: "dalaing" <dalaing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos manual: Adds some examples of how to use fdisk.
Date: Wed, 01 Nov 2017 03:47:06 +0000
Message-ID: <31068.rc148177264@nixpkgs.nixlore.dev>
In-Reply-To: <31068.rc148176718@nixpkgs.nixlore.dev>
References: <31068@nixpkgs.nixlore.dev> <31068.rc148176718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31068#discussion_r148177264
X-GitHub-Login: dalaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1404.xml b/nixos/doc/manual/release-notes/rl-1404.xml
> @@ -13,7 +13,7 @@ the following highlights:
>  <itemizedlist>
> 
>    <listitem><para>Installation on UEFI systems is now supported.  See
> -  <xref linkend="sec-uefi-installation"/> for
> +  <xref linkend="sec-installation"/> for

The docbook section for sec-uefi-installation is removed, as the instructions were folded into `installing.xml`
