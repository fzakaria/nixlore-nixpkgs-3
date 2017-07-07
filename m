From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Harden stdenv in two misc ways
Date: Fri, 07 Jul 2017 16:40:32 +0000
Message-ID: <27215.c313732565@nixpkgs.nixlore.dev>
In-Reply-To: <27215@nixpkgs.nixlore.dev>
References: <27215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27215#issuecomment-313732565
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think that given all that, asking MacOS users to nix-env -A nixpkgs.bash if they wish to use nix-shell is pretty lightweight.

Why not just make nix-shell depend on a Nix version of bash then on MacOSX? In that case, you don't need to educate MacOSX users.
