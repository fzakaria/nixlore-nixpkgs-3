From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gobetween: init at 0.7.0
Date: Sat, 18 Jan 2020 01:17:44 +0000
Message-ID: <77597.rc368194876@nixpkgs.nixlore.dev>
In-Reply-To: <77597.patch.08421c2cb5a4@nixpkgs.nixlore.dev>
References: <77597@nixpkgs.nixlore.dev> <77597.patch.08421c2cb5a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77597#discussion_r368194876
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gobetween/default.nix b/pkgs/servers/gobetween/default.nix
> @@ -0,0 +1,34 @@
> +{ buildGo112Module, fetchFromGitHub, lib, enableStatic ? false }:

This should be `buildGoModule` and assign `buildGo112Module` to `buildGoModule` from within all-packages.nix
