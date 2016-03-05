From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: programs.sqlite for darwin
Date: Sat, 05 Mar 2016 21:38:05 +0000
Message-ID: <11406.c192747034@nixpkgs.nixlore.dev>
In-Reply-To: <11406@nixpkgs.nixlore.dev>
References: <11406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11406#issuecomment-192747034
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, that command currently outputs suggestions of type `nix-env -iA nixos.foo`, so I assume that's why it's only generated on the "nixos" channels. Note that darwin might have a nontrivially different set of executable names, so it should probably get a separate database file.

BTW, @edolstra seems to have rewritten the script in the meantime. I know rather little about these personally.
