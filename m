From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hydra hashed mirror / tarballs.nixos.org ignores the name & version
Date: Wed, 09 Dec 2015 21:39:04 +0000
Message-ID: <2565.c163401649@nixpkgs.nixlore.dev>
In-Reply-To: <2565@nixpkgs.nixlore.dev>
References: <2565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2565#issuecomment-163401649
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recent versions of `pkgs.nixUnstable` include a new `nix-prefetch-url` command; unlike the old one, it supports `-A`. Running `nix-prefetch-url taskwarrior.nix -A src` will fetch the new tarball and print out the new hash, for easy pasting into the file.

Is this is sufficient?
