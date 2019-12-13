From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codeql: init at 2.0.0
Date: Fri, 13 Dec 2019 15:57:14 +0000
Message-ID: <75524.rc357712443@nixpkgs.nixlore.dev>
In-Reply-To: <75524.patch.f7d7980f82ca@nixpkgs.nixlore.dev>
References: <75524@nixpkgs.nixlore.dev> <75524.patch.f7d7980f82ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75524#discussion_r357712443
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/codeql/default.nix b/pkgs/development/tools/analysis/codeql/default.nix
> @@ -0,0 +1,55 @@
> +{ stdenv
> +, fetchzip
> +, zlib, xorg, freetype, alsaLib, jdk11, curl, lttng-ust

Please format every argument in 1 line.
