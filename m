From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] tree-wide: add missing parent icon themes
Date: Tue, 14 Apr 2020 18:50:17 +0000
Message-ID: <85229.rc408360057@nixpkgs.nixlore.dev>
In-Reply-To: <85229.rc408351202@nixpkgs.nixlore.dev>
References: <85229@nixpkgs.nixlore.dev> <85229.rc408351202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85229#discussion_r408360057
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/mint-y-icons/default.nix b/pkgs/desktops/cinnamon/mint-y-icons/default.nix
> @@ -18,6 +19,7 @@ stdenv.mkDerivation rec {
>  
>    propagatedUserEnvPkgs = [

This derivation was already using `propagatedUserEnvPkgs` and I have just added missing dependencies. I will change it to `propagatedBuildInputs`, handling the dependencies uniformly.
