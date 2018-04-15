From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-copy-closure invoked by nixops runs out of memory (OOM) on low mem systems
Date: Sun, 15 Apr 2018 12:13:28 +0000
Message-ID: <38808.c381401823@nixpkgs.nixlore.dev>
In-Reply-To: <38808@nixpkgs.nixlore.dev>
References: <38808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38808#issuecomment-381401823
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably caused by the upgrade to nix 2.0, and its increased memory consumption on path imports in general (not just those performed by nix copy).
