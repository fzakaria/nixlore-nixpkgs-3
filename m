From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Provide correct instructions how to upgrade Nix without nixpkgs.
Date: Tue, 18 Oct 2016 20:41:41 +0000
Message-ID: <17631.c254633047@nixpkgs.nixlore.dev>
In-Reply-To: <17631@nixpkgs.nixlore.dev>
References: <17631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17631#issuecomment-254633047
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar (I'm very late): `nixos-rebuild` has these fallbacks to use when it's unable to get (newer) nix the usual way: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/installer/tools/tools.nix#L41 ... but IMO we could well factor these out and use them on both places (and e.g. add a Darwin fallback).
