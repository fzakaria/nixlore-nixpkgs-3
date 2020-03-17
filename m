From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Document postgresql upgrade
Date: Tue, 17 Mar 2020 19:21:16 +0000
Message-ID: <82739.rc393914923@nixpkgs.nixlore.dev>
In-Reply-To: <82739.rc393910149@nixpkgs.nixlore.dev>
References: <82739@nixpkgs.nixlore.dev> <82739.rc393910149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82739#discussion_r393914923
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.xml b/nixos/modules/services/databases/postgresql.xml
> @@ -51,9 +43,7 @@ Type "help" for help.
>  -->
> 
>    <para>
> -   By default, PostgreSQL stores its databases in
> -   <filename>/var/lib/postgresql/$psqlSchema</filename>. You can override this using
> -   <xref linkend="opt-services.postgresql.dataDir"/>, e.g.
> +   By default, PostgreSQL stores its databases in <filename>/var/lib/postgresql/$psqlSchema</filename>. You can override this using <xref linkend="opt-services.postgresql.dataDir"/>, e.g.

https://github.com/NixOS/nixpkgs/commit/641f6356d387ef493812de23f75114effc0cc398
