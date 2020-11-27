From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot: add mono support
Date: Fri, 27 Nov 2020 01:08:46 +0000
Message-ID: <88006.rc531289258@nixpkgs.nixlore.dev>
In-Reply-To: <88006.patch.a6b1d209b22f@nixpkgs.nixlore.dev>
References: <88006@nixpkgs.nixlore.dev> <88006.patch.a6b1d209b22f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88006#discussion_r531289258
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/mono-deps.nix b/pkgs/development/tools/godot/mono-deps.nix
> @@ -0,0 +1,152 @@
> +{ fetchurl }: let

I am not that familiar with mono in nix but you used a tool to generate this? If so we should probably add an update script for it.
