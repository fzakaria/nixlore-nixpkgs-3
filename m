From: "nthorne" <nthorne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bashdb: init at 4.4-0.92
Date: Sun, 29 Jan 2017 21:00:14 +0000
Message-ID: <22275.rc98363059@nixpkgs.nixlore.dev>
In-Reply-To: <22275.rc98361759@nixpkgs.nixlore.dev>
References: <22275@nixpkgs.nixlore.dev> <22275.rc98361759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22275#discussion_r98363059
X-GitHub-Login: nthorne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/bashdb/default.nix b/pkgs/development/tools/misc/bashdb/default.nix
> @@ -1,10 +1,15 @@
>  { stdenv, fetchurl }:
>  
> +let
> +  basename = "bashdb-4.4-0.92";

Ah. That makes it a lot clearer; thanks for explaining!
