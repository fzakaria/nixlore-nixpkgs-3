From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diskrsync: init at 20170927
Date: Tue, 16 Jan 2018 22:16:49 +0000
Message-ID: <33237.rc161903305@nixpkgs.nixlore.dev>
In-Reply-To: <33237.patch.07edef3dd30c@nixpkgs.nixlore.dev>
References: <33237@nixpkgs.nixlore.dev> <33237.patch.07edef3dd30c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33237#discussion_r161903305
X-GitHub-Login: nlewo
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

Could you please use the name format `NAME-unstable-YYYY-MM-DD` as specified in https://nixos.org/nixpkgs/manual/#sec-package-naming
