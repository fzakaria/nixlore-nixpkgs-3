From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PBIS AD login integration
Date: Sat, 25 Jan 2020 13:04:49 +0000
Message-ID: <78351.rc370932639@nixpkgs.nixlore.dev>
In-Reply-To: <78351.patch.e5bafdb33516@nixpkgs.nixlore.dev>
References: <78351@nixpkgs.nixlore.dev> <78351.patch.e5bafdb33516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78351#discussion_r370932639
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/pbis.nix b/nixos/modules/services/security/pbis.nix
> @@ -0,0 +1,148 @@
> +{ config, lib, pkgs, ... }:

I would encourage you to add yourself as a maintainer to this module, if you are interested in doing so.
