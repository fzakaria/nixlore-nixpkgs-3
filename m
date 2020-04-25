From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 20.03 Upgrade - qutebrowser and beets packages are broken
Date: Sat, 25 Apr 2020 10:40:12 +0000
Message-ID: <85980.c619358773@nixpkgs.nixlore.dev>
In-Reply-To: <85980@nixpkgs.nixlore.dev>
References: <85980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85980#issuecomment-619358773
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not related to the actual issue: you should not change system.stateVersion. See the comment in the default configuration.nix:
https://github.com/NixOS/nixpkgs/blob/d19089e1e7ef569399cd010bffed739ba6ffb1fc/nixos/modules/installer/tools/tools.nix#L174-L180
and the manual section about upgrading: https://nixos.org/nixos/manual/index.html#sec-upgrading
