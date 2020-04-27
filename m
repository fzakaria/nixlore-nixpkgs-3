From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.stylish-haskell: fix broken dependencies
Date: Mon, 27 Apr 2020 07:08:08 +0000
Message-ID: <85656.r400677955@nixpkgs.nixlore.dev>
In-Reply-To: <85656@nixpkgs.nixlore.dev>
References: <85656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85656#pullrequestreview-400677955
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Oh sorry, one more thing.  Can you rebase this on the `release-20.03` branch instead of `nixos-20.03`, and change the base branch on github?

The `nixos-20.03` branch is just a copy of the 20.03 channel, while `release-20.03` is the actual branch that changes go into.

Once you do this, I'll merge this in.
