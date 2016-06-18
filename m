From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scanbd: add missing jpeg dependency
Date: Sat, 18 Jun 2016 13:49:27 +0000
Message-ID: <16304.c226943501@nixpkgs.nixlore.dev>
In-Reply-To: <16304@nixpkgs.nixlore.dev>
References: <16304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16304#issuecomment-226943501
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd like to prevent other missing dependencies, but I'm not completely sure how to test this in isolation; the link in the pull request template (nix.useSandbox) does not work properly.

[nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) has [only recently](https://github.com/NixOS/nixpkgs/commit/7cf8daa2bbf7e9ac1b57305a22547271dca28a6e) been renamed to [nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox), I suspect the on-line manual will follow suit soon.
