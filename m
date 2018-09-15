From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] xorg: allow overriding via overrideScope'
Date: Sat, 15 Sep 2018 03:18:28 +0000
Message-ID: <45328.c421526801@nixpkgs.nixlore.dev>
In-Reply-To: <45328@nixpkgs.nixlore.dev>
References: <45328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45328#issuecomment-421526801
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased to resolve the conflict, fixed `callPackagesWith` vs `callPackageWith`.

It sounds like you've got a clear idea of how to make this nicer, but I'm not familiar enough with the splicing to grasp it. Can you expand a bit on how implementing `callPackageWithoutXorg` would look?

As for using`lib.fixedPoints.extends`, would that require changing `default.nix` and `overrides.nix` to take `pkgs` explicitly instead of being called with `callPackage`?

Thanks for looking at this!
