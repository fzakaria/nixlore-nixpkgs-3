From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diskrsync: init at 20170927
Date: Mon, 29 Jan 2018 19:32:37 +0000
Message-ID: <33237.rc164539181@nixpkgs.nixlore.dev>
In-Reply-To: <33237.rc161903305@nixpkgs.nixlore.dev>
References: <33237@nixpkgs.nixlore.dev> <33237.rc161903305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33237#discussion_r164539181
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/diskrsync/default.nix b/pkgs/tools/backup/diskrsync/default.nix
> @@ -0,0 +1,27 @@
> +{ buildGoPackage, fetchFromGitHub, stdenv }:
> +
> +buildGoPackage rec {
> +
> +  name = "${pname}-${version}";
> +  pname = "diskrsync";
> +  version = "20170927";

Fixed.
