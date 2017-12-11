From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: Daedalus wallet
Date: Mon, 11 Dec 2017 06:13:30 +0000
Message-ID: <32516.c350631598@nixpkgs.nixlore.dev>
In-Reply-To: <32516@nixpkgs.nixlore.dev>
References: <32516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32516#issuecomment-350631598
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could do this with elf patching, which is something I'm doing right now. I can put up a pull request tonight. This is a similar approach to packaging the Signal Desktop app or any other pre-built binaries.

Building Daedalus entirely with Nix is probably a non-trivial project, I tried with a first-pass using `nixfromnpm` but it failed on some dependency version bounds that it couldn't find in the public NPM registry.
