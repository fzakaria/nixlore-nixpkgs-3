From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meta issue about kernel features dependencies
Date: Mon, 28 May 2018 03:54:42 +0000
Message-ID: <41103.c392412352@nixpkgs.nixlore.dev>
In-Reply-To: <41103@nixpkgs.nixlore.dev>
References: <41103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41103#issuecomment-392412352
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly enough, at least for services/programs one can use boot.kernelPatches to achieve this it seems:
https://github.com/NixOS/nixpkgs/blob/release-18.03/nixos/modules/misc/crashdump.nix
