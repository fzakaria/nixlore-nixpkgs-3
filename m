From: "sjmackenzie" <sjmackenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage fetch-builder.sh fails if package doesn't contain Cargo.lock
Date: Wed, 09 Dec 2015 21:30:38 +0000
Message-ID: <8186.c163397536@nixpkgs.nixlore.dev>
In-Reply-To: <8186@nixpkgs.nixlore.dev>
References: <8186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8186#issuecomment-163397536
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wizeman sure!

this is the bit I include it: https://github.com/fractalide/nixos-infrastructure/blob/master/profiles/development.nix#L8

this is expression: https://github.com/fractalide/nixos-infrastructure/blob/master/pkgs/capnpc-rust.nix

here is where I include it into my machine: https://github.com/fractalide/nixos-infrastructure/blob/master/machines/rivergod.nix#L20

A simple way to reproduce it is `cd` into this directory `nixos-infrastructure/pkgs` then run `nix-build` (comment out the `boot` line for sanity sake)

Much appreciated!
