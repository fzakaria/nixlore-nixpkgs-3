From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kitty does not start more
Date: Mon, 11 Apr 2022 07:35:13 +0000
Message-ID: <80936.c1094654051@nixpkgs.nixlore.dev>
In-Reply-To: <80936@nixpkgs.nixlore.dev>
References: <80936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80936#issuecomment-1094654051
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: I use `nixos-unstable` as my system flake. Stuff works fine when running, e.g., `nix run nixos-unstable#glxinfo`. However, if I use an older flake such as `nix run nixos-21.11#glxinfo`, I get the same errors mentioned in this thread.

I bumped into this because `nixos-unstable#calibre` is broken at the moment, and I cannot run `nixos-21-.11#calibre` either.
