From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add udev rules for Ledger devices
Date: Thu, 03 May 2018 22:49:38 +0000
Message-ID: <39950.rc185957069@nixpkgs.nixlore.dev>
In-Reply-To: <39950@nixpkgs.nixlore.dev>
References: <39950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39950#discussion_r185957069
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1809.xml b/nixos/doc/manual/release-notes/rl-1809.xml
> @@ -52,9 +52,11 @@ $ nix-instantiate -E '(import &lt;nixpkgsunstable&gt; {}).gitFull'
> [...]
> 
>    <itemizedlist>
> -   <listitem>
> -    <para></para>
> -   </listitem>
> +    <listitem>
> +     <para>
> +      <literal>./services/hardware/ledger.nix</literal>

I think this section is usually auto-generated before release.
