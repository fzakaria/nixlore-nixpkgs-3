From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bazel-remote: init at 57a18163783d3d0cb199ad93bcc788c864ec4140
Date: Thu, 21 Mar 2019 20:34:40 +0000
Message-ID: <55188.rc267945833@nixpkgs.nixlore.dev>
In-Reply-To: <55188.patch.7dc1beaffc02@nixpkgs.nixlore.dev>
References: <55188@nixpkgs.nixlore.dev> <55188.patch.7dc1beaffc02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55188#discussion_r267945833
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/bazel-remote/default.nix b/pkgs/servers/bazel-remote/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, fetchFromGitHub, buildGoPackage }:
> +
> +buildGoPackage {

is this duplicating #55187? Can we please merge back into #54996 but have 3 separate commits? It's difficult to review or test the PRs as it.
