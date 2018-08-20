From: "barakb" <barakb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmdk: init at 1.4.1
Date: Mon, 20 Aug 2018 13:26:38 +0000
Message-ID: <44485.rc211260046@nixpkgs.nixlore.dev>
In-Reply-To: <44485.rc207744980@nixpkgs.nixlore.dev>
References: <44485@nixpkgs.nixlore.dev> <44485.rc207744980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44485#discussion_r211260046
X-GitHub-Login: barakb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pmdk/default.nix b/pkgs/development/libraries/pmdk/default.nix
> @@ -0,0 +1,37 @@
> +{ stdenv, fetchFromGitHub, pkgconfig, autoconf, automake, doxygen, graphviz, pandoc
> +}:
> +
> +stdenv.mkDerivation rec {
> +       name="pmdk-1.4.1";

Thanks.
