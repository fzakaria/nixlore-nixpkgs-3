From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neo4j permissions fail on config, log, and data directories
Date: Thu, 07 Feb 2019 17:16:55 +0000
Message-ID: <21688.c461517267@nixpkgs.nixlore.dev>
In-Reply-To: <21688@nixpkgs.nixlore.dev>
References: <21688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21688#issuecomment-461517267
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lunamystry I was referring to the NixOS module system, in that case, the [`services.neo4j` tree](https://nixos.org/nixos/options.html#services.neo4j)  - which only works on NixOS itself.

I can't really provide guidance on how to set this up manually - you might want to look into how the nixos module configures and starts it:
https://github.com/NixOS/nixpkgs/blob/release-18.09/nixos/modules/services/databases/neo4j.nix#L605
