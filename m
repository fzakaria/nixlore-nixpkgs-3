From: "dshatz" <dshatz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kraft-invoicing: init at 2.1.0
Date: Sun, 15 Mar 2026 12:55:43 +0000
Message-ID: <492567.rc2936706703@nixpkgs.nixlore.dev>
In-Reply-To: <492567.rc2936157467@nixpkgs.nixlore.dev>
References: <492567@nixpkgs.nixlore.dev> <492567.rc2936157467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492567#discussion_r2936706703
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260315125543.4OdHQSQmk9LI5q0Qm1Lk1lYx2dHISItTCzXpOM_mCDI@z>

> diff --git a/pkgs/by-name/kr/kraft-invoicing/package.nix b/pkgs/by-name/kr/kraft-invoicing/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  lib,
> +  fetchFromGitHub,
> +  libgit2,
> +  kdePackages,
> +  stdenv,
> +  cmake,
> +}:
> +stdenv.mkDerivation rec {

I think I understand the benefit. Changed.
