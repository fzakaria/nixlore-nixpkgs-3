From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_mysql-workbench:_8.0.15_=E2=86=92_8.0.19?=
Date: Thu, 12 Mar 2020 00:33:55 +0000
Message-ID: <82362.rc391344581@nixpkgs.nixlore.dev>
In-Reply-To: <82362.patch.070b49ed00b0@nixpkgs.nixlore.dev>
References: <82362@nixpkgs.nixlore.dev> <82362.patch.070b49ed00b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82362#discussion_r391344581
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mysql-workbench/default.nix b/pkgs/applications/misc/mysql-workbench/default.nix
> @@ -44,31 +77,68 @@ in stdenv.mkDerivation rec {
> [...]
> +    proj
> +
>      # python dependencies:
> -    paramiko pycairo pyodbc # sqlanydb
> +    paramiko
> +    pycairo
> +    pyodbc
> +    # sqlanydb

Should this commented-out dependency be kept in the code at all?
