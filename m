From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github PRs: utilize nixpkgs-lint
Date: Sun, 24 Jun 2018 00:01:23 +0000
Message-ID: <11265.c399718448@nixpkgs.nixlore.dev>
In-Reply-To: <11265@nixpkgs.nixlore.dev>
References: <11265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11265#issuecomment-399718448
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also see https://github.com/NixOS/nixpkgs/pull/37252 which was created to be able to type-check arbitrary (non-contravariant, aka no functions) nix data.

There is a working proof of concept for checking the whole of `meta` and the contents of derivations, you can find it [here](https://github.com/Profpatsch/nixpkgs/commits/types-simple-WIP) and see the types and the result of one such evaluation [here](https://github.com/Profpatsch/nixpkgs/commit/d74203a73651d2d404a4da5ae9b0bf87d5d4218d).
