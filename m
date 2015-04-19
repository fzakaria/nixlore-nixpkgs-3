From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix hruby by adding ruby_2_1 dependency
Date: Sun, 19 Apr 2015 22:01:53 +0000
Message-ID: <7442.c94318501@nixpkgs.nixlore.dev>
In-Reply-To: <7442@nixpkgs.nixlore.dev>
References: <7442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7442#issuecomment-94318501
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PierreR, thank you for the fixes. I've added appropriate overrides in https://github.com/peti/nixpkgs/commit/e83e110d55b884c1490762057be383c6d96eda26. I'll merge to `master` as soon as the test builds are done.

The Hydra builds are controlled by `cabal2nix`. https://github.com/NixOS/cabal2nix/commit/a6a28c6dd88afbff1f01f73e0de87ee9e21c69d0 enables them for `hruby` again.
