From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] A Makefile to build nixos manual
Date: Mon, 21 Jul 2014 14:45:03 +0000
Message-ID: <3333.c49614481@nixpkgs.nixlore.dev>
In-Reply-To: <3333@nixpkgs.nixlore.dev>
References: <3333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3333#issuecomment-49614481
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not needed, since you can already build the manual using `nix-buid -A system.build.manual.manual` (see http://nixos.org/nixos/manual/#sec-building-parts).
