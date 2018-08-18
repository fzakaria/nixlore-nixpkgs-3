From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] New lib.makeFullPerlPath function
Date: Sat, 18 Aug 2018 10:37:40 +0000
Message-ID: <45260.c414048743@nixpkgs.nixlore.dev>
In-Reply-To: <45260@nixpkgs.nixlore.dev>
References: <45260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45260#issuecomment-414048743
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `deprecated.nix` file got introduced as the result of the renaming of `misc.nix` 3 years ago (commit 0ae8b365b35fa1). And `misc.nix` got created as a fact that it does not belong to any named category (commit 599015e8b0). I think this function still behaves correctly with cross-compilation and multiple outputs.

Maybe we should just move it else-where as part of other changes.  Also the `closePropagation` function is still use in 5 places in Nixpkgs.
