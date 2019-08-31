From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mariadb: update packages
Date: Sat, 31 Aug 2019 10:21:50 +0000
Message-ID: <65222.rc319719080@nixpkgs.nixlore.dev>
In-Reply-To: <65222.patch.3def2b4b6a55@nixpkgs.nixlore.dev>
References: <65222@nixpkgs.nixlore.dev> <65222.patch.3def2b4b6a55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65222#discussion_r319719080
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/mariadb/connector-c/3_1.nix b/pkgs/servers/sql/mariadb/connector-c/3_1.nix
> @@ -0,0 +1,6 @@
> +{ callPackage, ... } @ args:
> +
> +callPackage ./default.nix (args // {

`./.` is the standard way to call `default.nix` in current directory.
