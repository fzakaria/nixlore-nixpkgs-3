From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ksonnet: init at 0.11.0
Date: Tue, 17 Jul 2018 12:38:31 +0000
Message-ID: <43644.rc203003428@nixpkgs.nixlore.dev>
In-Reply-To: <43644.rc202913555@nixpkgs.nixlore.dev>
References: <43644@nixpkgs.nixlore.dev> <43644.rc202913555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43644#discussion_r203003428
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/ksonnet/default.nix b/pkgs/applications/networking/cluster/ksonnet/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, buildGoPackage, fetchFromGitHub, ... }:
> +
> +let version = "0.11.0"; in

right, stripped that one :-)
