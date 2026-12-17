From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pocket-id: 2.19.3 -> 3.2.0
Date: Thu, 17 Dec 2026 19:07:38 +0000
Message-ID: <600960.c7817505098@nixpkgs.nixlore.dev>
In-Reply-To: <600960@nixpkgs.nixlore.dev>
References: <600960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600960#issuecomment-7817505098
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217190738.9WqlHEcDZt0WWham3WIoDsH_YDBU2Rx4S9T_86BpYOw@z>

On the current state (821eda2d, pocket-id 3.2.0, x86_64-linux), nixosTests.pocket-id still fails for me with an AssertionError. With the two /healthz lines from my earlier comment in nixos/tests/pocket-id.nix, the test passes, also with --rebuild. So far the PR only changes package.nix, so the test adjustment is still missing.

Translated from German.
Assisted-by: Claude Code (Claude Sonnet 5.5)
