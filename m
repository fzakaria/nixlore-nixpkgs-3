From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/rust: specify proper path to Cargo.lock
Date: Thu, 05 Mar 2020 02:31:33 +0000
Message-ID: <81762.r369259559@nixpkgs.nixlore.dev>
In-Reply-To: <81762@nixpkgs.nixlore.dev>
References: <81762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81762#pullrequestreview-369259559
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is fixed on the `staging` branch, and will be good to go once merged to `master`.  See here for details:
https://github.com/NixOS/nixpkgs/pull/80262

I've cherry-picked your first commit onto a local checkout of `staging` and verified it builds with no other changes required, so I guess there are three choices:

A) Send the PR bumping `cargo-raze` to staging, or
B) Send the PR to master, but keep using the legacy fetcher until the bugfix makes its way to master, or
C) Wait for staging to merge to master, then send the PR bumping `cargo-raze`

I'm OK with any of them, and if you keep using the legacy fetcher I'll clean it up once staging merges to master.
