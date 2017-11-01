From: "dalaing" <dalaing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos manual: Adds some examples of how to use fdisk.
Date: Wed, 01 Nov 2017 07:25:22 +0000
Message-ID: <31068.rc148195680@nixpkgs.nixlore.dev>
In-Reply-To: <31068.rc148176413@nixpkgs.nixlore.dev>
References: <31068@nixpkgs.nixlore.dev> <31068.rc148176413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31068#discussion_r148195680
X-GitHub-Login: dalaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.xml b/nixos/doc/manual/installation/installing.xml
> @@ -6,9 +6,18 @@
> [...]
>  <orderedlist>
> 
> -  <listitem><para>Boot from the CD.</para></listitem>
> +  <listitem><para>Boot from the CD.</para>
> +    <variablelist>
> +      <varlistentry><term>UEFI systems</term>
> +      <listitem><para>You should boot the live CD in UEFI mode
> +  (consult your specific hardware's documentation for instructions).

That is the kind of thing that motivated me to try to change as little as possible while putting this together :)
