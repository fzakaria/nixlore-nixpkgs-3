From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] torch-mlir: init at unstable-2026-02-12
Date: Wed, 25 Feb 2026 23:32:58 +0000
Message-ID: <490242.rc2856027204@nixpkgs.nixlore.dev>
In-Reply-To: <490242@nixpkgs.nixlore.dev>
References: <490242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490242#discussion_r2856027204
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260225233258.ankE0XJCMVxD_n5VqG8fUHBTtIL-Krxu68tpk3u8bS0@z>

> diff --git a/pkgs/by-name/to/torch-mlir/package.nix b/pkgs/by-name/to/torch-mlir/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  cmake,
> +  ninja,
> +  pkg-config,
> +  git,
> +  python313,

Can be just python3 and python3packages
