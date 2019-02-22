From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acpilight: init at 1.1
Date: Fri, 22 Feb 2019 20:35:33 +0000
Message-ID: <56220.rc259501295@nixpkgs.nixlore.dev>
In-Reply-To: <56220.patch.4cae259fceeb@nixpkgs.nixlore.dev>
References: <56220@nixpkgs.nixlore.dev> <56220.patch.4cae259fceeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56220#discussion_r259501295
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/acpilight/default.nix b/pkgs/misc/acpilight/default.nix
> @@ -0,0 +1,32 @@
> +{ stdenv, fetchgit, python36, udev, coreutils }:
> +
> +stdenv.mkDerivation rec {
> +  name = "acpilight-${version}";

Can be `pname = "acpilight";`
