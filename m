From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocksdb: package binary tools
Date: Wed, 18 Apr 2018 16:42:08 +0000
Message-ID: <38998.rc182493983@nixpkgs.nixlore.dev>
In-Reply-To: <38998.rc181694269@nixpkgs.nixlore.dev>
References: <38998@nixpkgs.nixlore.dev> <38998.rc181694269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38998#discussion_r182493983
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rocksdb/default.nix b/pkgs/development/libraries/rocksdb/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv
> +{ stdenv, lib

I've seen other reviewers ask that (@joachifm, @orivej), but I haven't seen a discussion.
