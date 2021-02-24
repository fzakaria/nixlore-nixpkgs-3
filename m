From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos 18.03 error: cannot add path '/nix/store/...-users-groups.json' because it lacks a valid signature
Date: Wed, 24 Feb 2021 05:08:29 +0000
Message-ID: <38975.c784769399@nixpkgs.nixlore.dev>
In-Reply-To: <38975@nixpkgs.nixlore.dev>
References: <38975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38975#issuecomment-784769399
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd guess that this breakage is related to the removal of `nix-copy-closure`'s `--sign` option which appears to have happened in 2018. At any rate this is more of a nix issue as the release in question EOL'ed a couple years ago.
