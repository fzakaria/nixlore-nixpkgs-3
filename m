From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] netbsd.compat: fix build with musl
Date: Sun, 10 Jun 2018 15:03:03 +0000
Message-ID: <41537.c396056061@nixpkgs.nixlore.dev>
In-Reply-To: <41537@nixpkgs.nixlore.dev>
References: <41537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41537#issuecomment-396056061
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we'll have to wait for it to work through staging. It's a true mass rebuild - every single hash will change.

FWIW I think we need to add some cross-compilation tests to release.nix to prevent this from happening again. The channel should block on some cross compilation things that we know should work.
