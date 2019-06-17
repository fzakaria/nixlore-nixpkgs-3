From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chrome-export: init at 2.0.2
Date: Mon, 17 Jun 2019 21:00:05 +0000
Message-ID: <63371.rc294515233@nixpkgs.nixlore.dev>
In-Reply-To: <63371.patch.b20cdceaecbe@nixpkgs.nixlore.dev>
References: <63371@nixpkgs.nixlore.dev> <63371.patch.b20cdceaecbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63371#discussion_r294515233
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/chrome-export/default.nix b/pkgs/tools/misc/chrome-export/default.nix
> @@ -0,0 +1,38 @@
> +{ stdenv, fetchFromGitHub
> +, python
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name = "chrome-export";

Please use ``pname``.
