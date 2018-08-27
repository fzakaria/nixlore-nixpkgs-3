From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] incron: init at 0.5.12
Date: Mon, 27 Aug 2018 21:02:51 +0000
Message-ID: <45638.rc213114510@nixpkgs.nixlore.dev>
In-Reply-To: <45638.rc213102702@nixpkgs.nixlore.dev>
References: <45638@nixpkgs.nixlore.dev> <45638.rc213102702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45638#discussion_r213114510
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/incron/default.nix b/pkgs/tools/system/incron/default.nix
> @@ -0,0 +1,35 @@
> +{ stdenv, fetchurl, bash }:
> +
> +stdenv.mkDerivation rec {
> +  name = "incron-0.5.12";
> +  src = fetchurl {

Thank you for explaining. I've adjusted as recommended. Thank you.
