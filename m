From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Document postgresql upgrade
Date: Tue, 17 Mar 2020 19:12:28 +0000
Message-ID: <82739.rc393910470@nixpkgs.nixlore.dev>
In-Reply-To: <82739.patch.a723672c20f9@nixpkgs.nixlore.dev>
References: <82739@nixpkgs.nixlore.dev> <82739.patch.a723672c20f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82739#discussion_r393910470
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.xml b/nixos/modules/services/databases/postgresql.xml
> @@ -63,25 +53,83 @@ Type "help" for help.
>    <title>Upgrading</title>
> 
>    <para>
> -   FIXME: document dump/upgrade/load cycle.
> +   Major PostgreSQL upgrade requires PostgreSQL downtime and a few imperative steps to be called. To simplify this process, use the following NixOS module:

You may want to link the upstream docs about upgrading (if any) here. This provides users an easy way to troubleshoot in case something goes wrong.

And it might be useful to remind people reading this to make a backup first :)
