From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amd-non-free: init @ 15.12
Date: Mon, 07 Mar 2016 03:04:37 +0000
Message-ID: <13567.c193070973@nixpkgs.nixlore.dev>
In-Reply-To: <13567@nixpkgs.nixlore.dev>
References: <13567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13567#issuecomment-193070973
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using this branch, my configuration does not build unless I set `services.acpid.enable = true`.
Otherwise, I get this error:

> error: The option value systemd.services.atieventsd in ..../nixpkgs/nixos/modules/hardware/video/amd.nix is not a submodule.

Other than that, this seems to work great!
