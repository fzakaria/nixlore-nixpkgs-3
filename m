From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mariadb: update packages
Date: Sat, 31 Aug 2019 10:26:11 +0000
Message-ID: <65222.rc319719224@nixpkgs.nixlore.dev>
In-Reply-To: <65222.patch.c13c90393437@nixpkgs.nixlore.dev>
References: <65222@nixpkgs.nixlore.dev> <65222.patch.c13c90393437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65222#discussion_r319719224
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -187,7 +187,7 @@ mapAliases ({
>    libintlOrEmpty = stdenv.lib.optional (!stdenv.isLinux || stdenv.hostPlatform.libc != "glibc") gettext; # added 2018-03-14
>    libjson_rpc_cpp = libjson-rpc-cpp; # added 2017-02-28
>    liblapackWithoutAtlas = liblapack; # added 2018-11-05
> -  libmysql = mysql.connector-c; # added # 2017-12-28, this was a misnomer refering to libmysqlclient
> +  libmysql = mariadb-connector-c; # added # 2017-12-28, this was a misnomer refering to libmysqlclient

is this comment still needed/accurate?
