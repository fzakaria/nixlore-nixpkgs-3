From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-closure: needs build system mkdir and jq
Date: Tue, 03 Jul 2018 15:52:55 +0000
Message-ID: <42794.c402205553@nixpkgs.nixlore.dev>
In-Reply-To: <42794@nixpkgs.nixlore.dev>
References: <42794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42794#issuecomment-402205553
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you verify that the OVA still works in VirtualBox? It's built with `nix-build nixos/release-combined.nix -A nixos.ova`. Also, you checked the `Tested via one or more NixOS test(s)` box, but I don't see any relevant test?
