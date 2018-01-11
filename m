From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] (Installation media) Bootloader artwork refresh
Date: Thu, 11 Jan 2018 12:39:31 +0000
Message-ID: <33686.c356922443@nixpkgs.nixlore.dev>
In-Reply-To: <33686@nixpkgs.nixlore.dev>
References: <33686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33686#issuecomment-356922443
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like there is or there was a suite of tests for the minimal iso. ~~I'm not familiar enough with hydra and tests to confirm whether or not it would be in use anymore.~~ It may need to be reviewed.

 * https://hydra.nixos.org/search?query=bootBiosUsb
 * https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/boot.nix
 * https://github.com/NixOS/nixpkgs/blob/master/nixos/release-combined.nix#L78
