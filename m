From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mariadb: update packages
Date: Sat, 31 Aug 2019 10:22:35 +0000
Message-ID: <65222.rc319719099@nixpkgs.nixlore.dev>
In-Reply-To: <65222.patch.50fbe46ae735@nixpkgs.nixlore.dev>
References: <65222@nixpkgs.nixlore.dev> <65222.patch.50fbe46ae735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65222#discussion_r319719099
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/mariadb/galera/25.nix b/pkgs/servers/sql/mariadb/galera/25.nix
> @@ -0,0 +1,6 @@
> +{ callPackage, ... } @ args:
> +
> +callPackage ./default.nix (args // {

`./.` is the standard way to call `default.nix` in current directory.
