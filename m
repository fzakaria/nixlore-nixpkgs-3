From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xorg programs missing from "command-not-found"
Date: Tue, 29 Dec 2015 12:39:00 +0000
Message-ID: <11996.c167781059@nixpkgs.nixlore.dev>
In-Reply-To: <11996@nixpkgs.nixlore.dev>
References: <11996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11996#issuecomment-167781059
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Add meta.platforms = unix to generate-expr-from-tarballs.pl?

I suppose so, though I'm not certain people really use such programs... Currently there's only an explicit list in https://github.com/nixos/nixpkgs/tree/master/pkgs/top-level/release.nix#L242.
