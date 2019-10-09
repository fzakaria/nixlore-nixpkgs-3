From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xterm: Replace by nixos/xsession
Date: Wed, 09 Oct 2019 17:48:52 +0000
Message-ID: <68371.c540113011@nixpkgs.nixlore.dev>
In-Reply-To: <68371@nixpkgs.nixlore.dev>
References: <68371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68371#issuecomment-540113011
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't this also include removing the lines
https://github.com/NixOS/nixpkgs/blob/2355cc13b92c2d435cb01c86c6bfe538e3191540/nixos/modules/services/x11/display-managers/default.nix#L110-L113
from `display-managers/default.nix`? Otherwise it seems to me that the `~/.xsession` file would take priority regardless of the choice of desktop manager.
