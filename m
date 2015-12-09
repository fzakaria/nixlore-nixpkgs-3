From: "Szczyp" <Szczyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bumblebee starts xorg with log file in nix store
Date: Wed, 09 Dec 2015 17:03:17 +0000
Message-ID: <11530.c163325290@nixpkgs.nixlore.dev>
In-Reply-To: <11530@nixpkgs.nixlore.dev>
References: <11530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11530#issuecomment-163325290
X-GitHub-Login: Szczyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought the patch got applied because i put it into `patches = [ ... ]` in `bumblebee/default.nix`. So now I'm trying to debug the patch application issue with nix-shell. When I manually `patchPhase` I get prompt to point to a file to patch because it can't find a patch target file.

sorry i accidentaly closed this issue
