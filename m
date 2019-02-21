From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dasht: init at v2.3.0
Date: Thu, 21 Feb 2019 11:44:07 +0000
Message-ID: <56099.rc258892278@nixpkgs.nixlore.dev>
In-Reply-To: <56099.patch.6490466c7dcc@nixpkgs.nixlore.dev>
References: <56099@nixpkgs.nixlore.dev> <56099.patch.6490466c7dcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56099#discussion_r258892278
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/dasht/default.nix b/pkgs/tools/misc/dasht/default.nix
> @@ -0,0 +1,54 @@
> +{ stdenv
> +, lib
> +, fetchFromGitHub
> +, makeWrapper
> +, coreutils
> +, sed

Use `gnused` here, because there is no `sed` attribute in nixpkgs
