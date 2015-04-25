From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: It's impossible to override expressions that have "meta.broken = true" set.
Date: Sat, 25 Apr 2015 15:51:02 +0000
Message-ID: <7541.c96231594@nixpkgs.nixlore.dev>
In-Reply-To: <7541@nixpkgs.nixlore.dev>
References: <7541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7541#issuecomment-96231594
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a bug in Nix/Nixpkgs: `meta.broken` is too strict. See also https://github.com/NixOS/cabal2nix/issues/130.
