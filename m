From: "curiousleo" <curiousleo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lorri: init at version unstable-2019-10-30
Date: Thu, 07 Nov 2019 08:38:48 +0000
Message-ID: <72889.rc343528540@nixpkgs.nixlore.dev>
In-Reply-To: <72889.rc343159027@nixpkgs.nixlore.dev>
References: <72889@nixpkgs.nixlore.dev> <72889.rc343159027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72889#discussion_r343528540
X-GitHub-Login: curiousleo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/lorri.nix b/nixos/modules/services/development/lorri.nix
> @@ -0,0 +1,57 @@
> +{ config, lib, pkgs, ... }:

I'm guessing this means it should be in a separate PR too? I'll do that for now.
