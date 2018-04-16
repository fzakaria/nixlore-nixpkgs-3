From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-copy-closure invoked by nixops runs out of memory (OOM) on low mem systems
Date: Mon, 16 Apr 2018 10:14:56 +0000
Message-ID: <38808.c381550552@nixpkgs.nixlore.dev>
In-Reply-To: <38808@nixpkgs.nixlore.dev>
References: <38808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38808#issuecomment-381550552
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no good reason for this AFAIK. Comments on nixos/nix#1681 reference a couple of commits that should fix this, they're just not in 2.0.
