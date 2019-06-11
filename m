From: "steve-chavez" <steve-chavez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pg-safeupdate: init at 1.2
Date: Tue, 11 Jun 2019 03:09:12 +0000
Message-ID: <62907.rc292263146@nixpkgs.nixlore.dev>
In-Reply-To: <62907.rc292243145@nixpkgs.nixlore.dev>
References: <62907@nixpkgs.nixlore.dev> <62907.rc292243145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62907#discussion_r292263146
X-GitHub-Login: steve-chavez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/packages.nix b/pkgs/servers/sql/postgresql/packages.nix
> @@ -44,4 +44,6 @@ self: super: {
>      pgrouting = super.callPackage ./ext/pgrouting.nix { };
>  
>      pg_partman = super.callPackage ./ext/pg_partman.nix { };
> +
> +    pg-safeupdate = super.callPackage ./ext/pg-safeupdate.nix { };

Sure. The extension name has that dash(`pg-safeupdate`) so I left it like that but I don't see a problem with changing it.
