From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pfsshell: init at 1.1.0
Date: Mon, 03 Feb 2020 10:27:17 +0000
Message-ID: <79142.rc374024969@nixpkgs.nixlore.dev>
In-Reply-To: <79142.patch.14a416884691@nixpkgs.nixlore.dev>
References: <79142@nixpkgs.nixlore.dev> <79142.patch.14a416884691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79142#discussion_r374024969
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/pfsshell/default.nix b/pkgs/tools/filesystems/pfsshell/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, fetchFromGitHub, meson, ninja }:
> +
> +stdenv.mkDerivation rec {
> +  version = "unstable-2020-01-10";

What is the reason to do not ship the stable release?
