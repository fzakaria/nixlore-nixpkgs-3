From: "Kiwi" <Kiwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hookup: fix build
Date: Sat, 29 Feb 2020 00:51:26 +0000
Message-ID: <81322.c592796108@nixpkgs.nixlore.dev>
In-Reply-To: <81322@nixpkgs.nixlore.dev>
References: <81322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81322#issuecomment-592796108
X-GitHub-Login: Kiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> you also need to remove the `meta.broken = true` entries, you only changed what gets fed into hackage2nix

i don't understand. the only place i know is the file that says not to edit that i thought gets fixed by what i did when hackag2nix runs daily. :( speaking of hackage2nix... i can't get it to work. https://github.com/NixOS/cabal2nix/tree/master/hackage2nix following those instructions it fails to build and i couldn't figure out a way to make it work. i'm trying to fix a bunch of copilot packages and arduino-copilot... i had it working but then i think more things broke. sigh
