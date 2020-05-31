From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] navidrome: init at 0.23.1
Date: Sun, 31 May 2020 13:33:14 +0000
Message-ID: <88928.rc432947652@nixpkgs.nixlore.dev>
In-Reply-To: <88928.patch.70fa933bf14a@nixpkgs.nixlore.dev>
References: <88928@nixpkgs.nixlore.dev> <88928.patch.70fa933bf14a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88928#discussion_r432947652
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/misc/navidrome/default.nix b/pkgs/servers/misc/navidrome/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, fetchurl }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "navidrome";
> +  version = "0.20.0";
> +
> +  src = fetchurl {

I can't do this becuse the archive does not contain a single directory/file, if I try I get `error: zip file must contain a single file or directory`
