From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error description is printed 3 times during nixos-rebuild
Date: Wed, 24 Oct 2018 13:07:36 +0000
Message-ID: <16453.c432648189@nixpkgs.nixlore.dev>
In-Reply-To: <16453@nixpkgs.nixlore.dev>
References: <16453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16453#issuecomment-432648189
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The use case is when the current Nix is too old to evaluate Nixpkgs. In that case we need to fall through to using a binary from the binary cache. BTW, the `--fast` flag skips this.
