From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wgephemeralpeer: init at 1.0.6
Date: Mon, 28 Dec 2026 13:23:44 +0000
Message-ID: <565422.rc5074387377@nixpkgs.nixlore.dev>
In-Reply-To: <565422.patch.df6b088509f2@nixpkgs.nixlore.dev>
References: <565422@nixpkgs.nixlore.dev> <565422.patch.df6b088509f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565422#discussion_r5074387377
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wg/wgephemeralpeer/package.nix b/pkgs/by-name/wg/wgephemeralpeer/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  fetchFromGitHub,
> +  buildGoModule,
> +  lib,
> +}:
> +
> +buildGoModule rec {
> +  pname = "wgephemeralpeer";
> +  version = "1.0.6";

please update to 1.0.7
