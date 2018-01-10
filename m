From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] haskell infra: Fix cross compilation to work with new system
Date: Wed, 10 Jan 2018 08:35:38 +0000
Message-ID: <26799.c356535445@nixpkgs.nixlore.dev>
In-Reply-To: <26799@nixpkgs.nixlore.dev>
References: <26799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26799#issuecomment-356535445
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 There are a handful of `pkgs.stdenv.is*` checks in `pkgs/development/haskell-modules/configuration-common.nix`, but I don't see those here. Is that an oversight, or is `pkgs.stdenv` somehow set properly for cross-compiles by the time it gets to that module?
