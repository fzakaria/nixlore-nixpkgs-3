From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs doc: add installCheck phase
Date: Wed, 28 Sep 2016 07:21:23 +0000
Message-ID: <19027.rc80855571@nixpkgs.nixlore.dev>
In-Reply-To: <19027.patch.41d62fdea863@nixpkgs.nixlore.dev>
References: <19027@nixpkgs.nixlore.dev> <19027.patch.41d62fdea863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19027#discussion_r80855571
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv.xml b/doc/stdenv.xml
> @@ -988,6 +988,42 @@ set debug-file-directory ~/.nix-profile/lib/debug
> [...]
> +
> +  <varlistentry>
> +    <term><varname>doInstallCheck</varname></term>
> +    <listitem><para>If set to a non-empty string, the installCheck phase is
> +    executed, otherwise it is skipped (default).  Thus you should set
> +
> +    <programlisting>
> +doInstallCheck = true;</programlisting>

indentation?
