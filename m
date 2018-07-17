From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ksonnet: init at 0.11.0
Date: Tue, 17 Jul 2018 07:07:43 +0000
Message-ID: <43644.rc202913555@nixpkgs.nixlore.dev>
In-Reply-To: <43644.patch.cf00b9aff489@nixpkgs.nixlore.dev>
References: <43644@nixpkgs.nixlore.dev> <43644.patch.cf00b9aff489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43644#discussion_r202913555
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/ksonnet/default.nix b/pkgs/applications/networking/cluster/ksonnet/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, buildGoPackage, fetchFromGitHub, ... }:
> +
> +let version = "0.11.0"; in

This is then useless
