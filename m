From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] tree-wide: add missing parent icon themes
Date: Tue, 14 Apr 2020 19:13:54 +0000
Message-ID: <85229.rc408373915@nixpkgs.nixlore.dev>
In-Reply-To: <85229.rc408351202@nixpkgs.nixlore.dev>
References: <85229@nixpkgs.nixlore.dev> <85229.rc408351202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85229#discussion_r408373915
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/mint-y-icons/default.nix b/pkgs/desktops/cinnamon/mint-y-icons/default.nix
> @@ -18,6 +19,7 @@ stdenv.mkDerivation rec {
>  
>    propagatedUserEnvPkgs = [

It is not documented because it is frowned upon since it breaks purity.

But reading https://github.com/NixOS/nixpkgs/issues/34657#issuecomment-363465755, `propagatedBuildInputs` might not work.

Relevant: https://github.com/NixOS/nixpkgs/issues/43049
