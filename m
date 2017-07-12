From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: New user on Ubuntu can not use nix-env commands
Date: Wed, 12 Jul 2017 19:49:16 +0000
Message-ID: <27184.c314877160@nixpkgs.nixlore.dev>
In-Reply-To: <27184@nixpkgs.nixlore.dev>
References: <27184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27184#issuecomment-314877160
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's [stated in the docs](https://nixos.org/nix/manual/#ch-installing-binary) that what you did
> will perform a single-user installation of Nix, meaning that /nix is owned by the invoking user

Thus your issue is expected behaviour and can probably be closed.
To set up a multi-user installation you should follow the instructions in the chapter [Multi-user mode](https://nixos.org/nix/manual/#ssec-multi-user)
