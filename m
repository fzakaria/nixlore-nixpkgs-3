From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wmutils-opt: init at v1.0
Date: Mon, 30 Jan 2017 20:35:53 +0000
Message-ID: <22281.rc98534615@nixpkgs.nixlore.dev>
In-Reply-To: <22281.patch.f6e2772cd303@nixpkgs.nixlore.dev>
References: <22281@nixpkgs.nixlore.dev> <22281.patch.f6e2772cd303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22281#discussion_r98534615
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/wmutils-opt/default.nix b/pkgs/tools/X11/wmutils-opt/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, fetchurl, libxcb }:

Let's replace `fetchurl` with `fetchFromGitHub`.
