From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib platform parsing: Fix windows support to conform to LLVM
Date: Fri, 28 Apr 2017 17:21:50 +0000
Message-ID: <25275.c298056926@nixpkgs.nixlore.dev>
In-Reply-To: <25275@nixpkgs.nixlore.dev>
References: <25275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25275#issuecomment-298056926
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oof sorry I thought I tested everything! Unfortunately I'm now on vacation sans laptop too. That test means the definition of `lib.systems.doubles.all` changed. If you post it vs the hardcoded value it was before (in lib/tests/systems.nix or so), I'll try to diagnose.
