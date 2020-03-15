From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] secp256k1-haskell: unbreak via override
Date: Sun, 15 Mar 2020 02:20:09 +0000
Message-ID: <82562.c599158706@nixpkgs.nixlore.dev>
In-Reply-To: <82562@nixpkgs.nixlore.dev>
References: <82562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82562#issuecomment-599158706
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the best thing to now do here? Rebase away the changes in configuration-nix.nix?

How about waiting for a week or so for peti to merge in the change in NixOS/cabal2nix#444 and release a new version of hackage2nix.

When that happens, please rebase this PR and just leave the part that marks the package unbroken.  (You could also just combine your two open PRs into one to make it easier to keep track of.)

If the above PR doesn't get merged within a week or so, please feel free to ping me one more time on this PR and I will go ahead and merge it in as-is.
