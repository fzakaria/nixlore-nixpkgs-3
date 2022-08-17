From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/modules/security/pam_mount.nix
Date: Wed, 17 Aug 2022 03:37:32 +0000
Message-ID: <50400.c1217422118@nixpkgs.nixlore.dev>
In-Reply-To: <50400@nixpkgs.nixlore.dev>
References: <50400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50400#issuecomment-1217422118
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `pam_mount` module has gotten a lot of new options since 2018, allowing you to set everything you wanted to do there in the `extraVolumes` option. Therefore this should not be a problem anymore.
