From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonobuoy: init at 0.15.0
Date: Tue, 02 Jul 2019 14:02:14 +0000
Message-ID: <63970.rc299499218@nixpkgs.nixlore.dev>
In-Reply-To: <63970.patch.0d8e17f32c30@nixpkgs.nixlore.dev>
References: <63970@nixpkgs.nixlore.dev> <63970.patch.0d8e17f32c30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63970#discussion_r299499218
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/sonobuoy/default.nix b/pkgs/applications/networking/cluster/sonobuoy/default.nix
> @@ -0,0 +1,42 @@
> +{ lib, buildGoPackage, fetchFromGitHub }:
> +
> +buildGoPackage rec {
> +  name    = "sonobuoy-${version}";

whats up with this indentation? is this from a tool?
