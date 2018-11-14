From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: RuneScape NXT Client (runescape-launcher)
Date: Wed, 14 Nov 2018 16:06:35 +0000
Message-ID: <30582.c438717319@nixpkgs.nixlore.dev>
In-Reply-To: <30582@nixpkgs.nixlore.dev>
References: <30582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30582#issuecomment-438717319
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After adding the libglvnd package as a dep to wrapper.nix, this error went away, just for another to take its place [...]

Maybe this will help once it hits `master`: https://github.com/NixOS/nixpkgs/commit/d60421571af455fb6b39478551911a1a134c33ef
Error explanation: https://stackoverflow.com/a/156387
