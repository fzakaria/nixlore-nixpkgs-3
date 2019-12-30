From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/*: Add types to the database module options
Date: Mon, 30 Dec 2019 02:23:41 +0000
Message-ID: <76667.rc361887306@nixpkgs.nixlore.dev>
In-Reply-To: <76667.patch.15db1e30dfaa@nixpkgs.nixlore.dev>
References: <76667@nixpkgs.nixlore.dev> <76667.patch.15db1e30dfaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76667#discussion_r361887306
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/firebird.nix b/nixos/modules/services/databases/firebird.nix
> @@ -64,20 +59,23 @@ in
>  
>        port = mkOption {
>          default = "3050";

Shouldn't we use an int here if that option now represents a port?
