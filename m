From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Document postgresql upgrade
Date: Tue, 17 Mar 2020 19:11:50 +0000
Message-ID: <82739.rc393910149@nixpkgs.nixlore.dev>
In-Reply-To: <82739.patch.a723672c20f9@nixpkgs.nixlore.dev>
References: <82739@nixpkgs.nixlore.dev> <82739.patch.a723672c20f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82739#discussion_r393910149
X-GitHub-Login: Ma27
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

Any reason this is in one line now? IIRC this doesn't have any effect on the rendered result from docbook and I found the previous version easier to edit.
