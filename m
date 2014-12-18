From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Generics sop cabal problem
Date: Thu, 18 Dec 2014 14:30:57 +0000
Message-ID: <5387.c67492851@nixpkgs.nixlore.dev>
In-Reply-To: <5387@nixpkgs.nixlore.dev>
References: <5387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5387#issuecomment-67492851
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new version fixes the build error. See https://github.com/well-typed/generics-sop/issues/3 for details.

Oh, and one more thing: Please do _not_ edit Haskell expressions manually! These kind of changes should be made only via cabal2nix, otherwise your edits will be lost the next time the package set is re-generated.
