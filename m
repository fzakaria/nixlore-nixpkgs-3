From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos manual: Adds some examples of how to use fdisk.
Date: Wed, 01 Nov 2017 03:34:48 +0000
Message-ID: <31068.rc148176413@nixpkgs.nixlore.dev>
In-Reply-To: <31068.patch.0cf74190a958@nixpkgs.nixlore.dev>
References: <31068@nixpkgs.nixlore.dev> <31068.patch.0cf74190a958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31068#discussion_r148176413
X-GitHub-Login: disassembler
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

should we be recommending the refind tool? What benefit does that give the user?
