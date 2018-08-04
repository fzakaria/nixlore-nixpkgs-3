From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (WIP) matrix-synapse: 0.31.2 -> 0.33.0
Date: Sat, 04 Aug 2018 03:04:55 +0000
Message-ID: <43889.c410418310@nixpkgs.nixlore.dev>
In-Reply-To: <43889@nixpkgs.nixlore.dev>
References: <43889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43889#issuecomment-410418310
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: I've just learned the existence of tests for `matrix-synapse`, and despite this backport working in production on my server for two weeks, it appears that the NixOS test for `matrix-synapse` doesn't pass.

This is thus currently not ready for for merge. I'll fix it if the outcome of https://github.com/NixOS/rfcs/pull/29 is that such a backport should be merged :)
