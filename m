From: "berce" <berce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcscd: add plugin for ACS ACR38U smartcard reader
Date: Tue, 05 Dec 2017 19:16:08 +0000
Message-ID: <32355.c349410561@nixpkgs.nixlore.dev>
In-Reply-To: <32355@nixpkgs.nixlore.dev>
References: <32355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32355#issuecomment-349410561
X-GitHub-Login: berce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Like other 'plugins' for `pcscd`
- this plugin is added to `top-level/all-packages.nix`. Wouldn't it be better to list the plugins in `pcscd.nix` instead?
- it is located in `pkgs/tools/security`. Wouldn't `nixos/services/hardware/` be a better place? That's where `pcscd` is.

Currently it's hard to find what plugins are available for `pcscd`.
