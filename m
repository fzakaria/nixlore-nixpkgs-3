From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clustergit: init at 2018-04-18
Date: Thu, 01 Nov 2018 08:43:39 +0000
Message-ID: <49457.rc229972565@nixpkgs.nixlore.dev>
In-Reply-To: <49457.patch.d571f6c42499@nixpkgs.nixlore.dev>
References: <49457@nixpkgs.nixlore.dev> <49457.patch.d571f6c42499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49457#discussion_r229972565
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/clustergit/default.nix b/pkgs/tools/misc/clustergit/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, fetchFromGitHub }:

Required python dependencies missing
