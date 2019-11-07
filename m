From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Prevent `mkIf`'s from being `//`'d, and co.
Date: Thu, 07 Nov 2019 11:21:33 +0000
Message-ID: <72949.c551038100@nixpkgs.nixlore.dev>
In-Reply-To: <72949@nixpkgs.nixlore.dev>
References: <72949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72949#issuecomment-551038100
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra See https://github.com/NixOS/nixpkgs/pull/72949/checks?check_run_id=291926489

I'm not entirely sure what this eval run includes, it might be `nix-instantiate nixos/release-combined.nix -A tested`. @grahamc Can you confirm this?
