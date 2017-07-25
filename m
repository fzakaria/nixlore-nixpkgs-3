From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Fixes for various bugs introduced by stdenv update in staging
Date: Tue, 25 Jul 2017 13:55:14 +0000
Message-ID: <27522.c317745005@nixpkgs.nixlore.dev>
In-Reply-To: <27522@nixpkgs.nixlore.dev>
References: <27522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27522#issuecomment-317745005
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I second giving @Ericson2314 his own Hydra job for testing his cross-compilation changes. When I was making sweeping changes to the Darwin stdenv (which is if anything less impactful to everyone than the work he's doing), I used the `copumpkin-wip` job on Hydra and it was extremely helpful for finding things I would've never found otherwise. Combined with "incrementalism" in my changes, that allowed me to make some pretty sweeping changes to a lot of the Darwin fundamentals a few months ago, without anyone really noticing (at least not negatively).
