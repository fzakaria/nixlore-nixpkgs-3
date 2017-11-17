From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-surfboard-exporter: init at 2.0.0
Date: Fri, 17 Nov 2017 20:06:32 +0000
Message-ID: <31645.rc151778170@nixpkgs.nixlore.dev>
In-Reply-To: <31645.patch.0ea108c3f85d@nixpkgs.nixlore.dev>
References: <31645@nixpkgs.nixlore.dev> <31645.patch.0ea108c3f85d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31645#discussion_r151778170
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/surfboard-exporter.nix b/pkgs/servers/monitoring/prometheus/surfboard-exporter.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, lib, buildGoPackage, fetchFromGitHub }:
> +
> +buildGoPackage rec {
> +  name = "surfboard_exporter-${version}";
> +  version = "2.0.0";
> +  rev = version;

This line is redundant.
