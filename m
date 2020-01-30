From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupatch: Don't fetch from cgit URLs with unstable hashes
Date: Thu, 30 Jan 2020 04:33:13 +0000
Message-ID: <78799.c580078655@nixpkgs.nixlore.dev>
In-Reply-To: <78799@nixpkgs.nixlore.dev>
References: <78799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78799#issuecomment-580078655
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fetchpatch's code comments mention cgit https://github.com/NixOS/nixpkgs/blob/01dfd41455ca5665b05a4fb25472bd4f1d1a7bf8/pkgs/build-support/fetchpatch/default.nix#L4.
This leads me to believe that if we used `fetchpatch` it normalizes the patch effectively mitigating this issue.
