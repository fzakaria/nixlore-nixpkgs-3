From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Fixes for various bugs introduced by stdenv update in staging
Date: Fri, 21 Jul 2017 15:06:09 +0000
Message-ID: <27522.c317026360@nixpkgs.nixlore.dev>
In-Reply-To: <27522@nixpkgs.nixlore.dev>
References: <27522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27522#issuecomment-317026360
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is the sort of thing that is nearly universal among other projects the size of Nixpkgs. Until we have a policy about this, and infrastructure to back it up, this kind of problem will continue to make working on Nixpkgs an often miserable experience. ☹️

Right I do think individual users do not necessarily have the compute capacity to rebuild the world, but `hydra.nixos.org` does. For non-mass rebuild PRs, this is easy. For mass-rebuild PRs, we'll have to be clever about resource allocation, but I think the problem is still solvable. CF: https://internals.rust-lang.org/t/batched-merge-rollup-feature-has-landed-on-bors/1019
