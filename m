From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Fixes for various bugs introduced by stdenv update in staging
Date: Fri, 21 Jul 2017 11:16:25 +0000
Message-ID: <27522.c316975389@nixpkgs.nixlore.dev>
In-Reply-To: <27522@nixpkgs.nixlore.dev>
References: <27522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27522#issuecomment-316975389
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The guidelines in the Nixpkgs manual already state what we expect from contributors so I suggest to extend that part instead.

What is the difference between listing a policy in the Nixpkgs manual, listing it in `CONTRIBUTING.md`, and listing it in the PR template? Except for the more detailed instructions about testing `stdenv`, everything I added to `CONTRIBUTING` is already a checkbox in the PR template. Why do we have those boxes if we don't expect people to check them?

> Hopefully in the future we could have CI again for pull requests. Or simply Hydra jobs for those that make (major) changes since not everyone has access to sufficiently powerful machines to build all reverse dependencies.

This is the sort of thing that is nearly universal among other projects the size of Nixpkgs. Until we have a policy about this, and infrastructure to back it up, this kind of problem will continue to make working on Nixpkgs an often miserable experience. ☹️
