From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Use Nix-builtin fetchurl where possible
Date: Tue, 15 Jan 2019 10:25:44 +0000
Message-ID: <41147.c454341930@nixpkgs.nixlore.dev>
In-Reply-To: <41147@nixpkgs.nixlore.dev>
References: <41147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41147#issuecomment-454341930
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would definitely be better if fetches are done by Nix rather than by builders, since then (one day) we can remove the ability of fixed-output derivations to fetch things from the network and thereby be arbitrarily irreproducible (https://github.com/NixOS/nix/issues/2270).
