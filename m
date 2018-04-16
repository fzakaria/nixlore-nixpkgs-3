From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocksdb: package binary tools
Date: Mon, 16 Apr 2018 10:52:07 +0000
Message-ID: <38998.rc181694269@nixpkgs.nixlore.dev>
In-Reply-To: <38998.patch.f2e16a647ac0@nixpkgs.nixlore.dev>
References: <38998@nixpkgs.nixlore.dev> <38998.patch.f2e16a647ac0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38998#discussion_r181694269
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rocksdb/default.nix b/pkgs/development/libraries/rocksdb/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv
> +{ stdenv, lib

Use `stdenv.lib` instead.
