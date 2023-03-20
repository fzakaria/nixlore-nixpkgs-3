From: "matu3ba" <matu3ba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env uses a ton of memory
Date: Mon, 20 Mar 2023 00:37:43 +0000
Message-ID: <38635.c1475459150@nixpkgs.nixlore.dev>
In-Reply-To: <38635@nixpkgs.nixlore.dev>
References: <38635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38635#issuecomment-1475459150
X-GitHub-Login: matu3ba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Zig master has now a declarative build system and handles user-provided memory limits (but not yet cgroups/lockdown for strict enforcing and graceful retries etc). 
I'm quite surprised to hear that nobody implemented user-providable memory quotas with graceful fallbacks yet.
