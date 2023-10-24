From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Consider building unfreeRedistributable Packages
Date: Tue, 24 Oct 2023 01:46:04 +0000
Message-ID: <83884.c1776335182@nixpkgs.nixlore.dev>
In-Reply-To: <83884@nixpkgs.nixlore.dev>
References: <83884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83884#issuecomment-1776335182
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Madouura I think it won't be a lie if I said that the neither hydra.nixos.org nor cache.nixos.org are going to touch unfree packages, especially those marked as sourceProvenance=binaryNative.

This doesn't mean "no support" yet. There have been experiments like nixpkgs-unfree{,-redistributable}.cachix.org and cuda-maintainers.cachix.org, and there's clearly interest. For the sake of transparency, one potential direction might be the nixpkgs opencollective and a space in the nix-community github organization.

Say, are you in any of the nixos dev or cuda matrix channels?
