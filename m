From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] really check requiredKernelConfig
Date: Sun, 11 Jul 2021 05:23:16 +0000
Message-ID: <69013.c877743657@nixpkgs.nixlore.dev>
In-Reply-To: <69013@nixpkgs.nixlore.dev>
References: <69013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69013#issuecomment-877743657
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And, ... I might be wrong, but it looks like IFD in the present form of Nix-implementation (because of `builtins.readFile`), but  bash/perl/whatsoever-implemenation will not be IFD (just like configchecking of webservers are done)
