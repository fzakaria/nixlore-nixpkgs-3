From: "lihop" <lihop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot: add mono support
Date: Wed, 06 Jan 2021 16:07:31 +0000
Message-ID: <88006.rc552750206@nixpkgs.nixlore.dev>
In-Reply-To: <88006.rc531289258@nixpkgs.nixlore.dev>
References: <88006@nixpkgs.nixlore.dev> <88006.rc531289258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88006#discussion_r552750206
X-GitHub-Login: lihop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/mono-deps.nix b/pkgs/development/tools/godot/mono-deps.nix
> @@ -0,0 +1,152 @@
> +{ fetchurl }: let

I have added a `generate-mono-deps.sh` script to generate this file.
