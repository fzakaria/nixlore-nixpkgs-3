From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv for nix-shell is broken on master
Date: Wed, 19 Jul 2017 19:56:57 +0000
Message-ID: <27493.c316498780@nixpkgs.nixlore.dev>
In-Reply-To: <27493@nixpkgs.nixlore.dev>
References: <27493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27493#issuecomment-316498780
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't really think of a reason not to use bash from nixpkgs, nix-shell already knows about [`pkgs.runCommand`](https://github.com/NixOS/nix/blob/0a5a867758285ee07334a44ede336ae75fd51c50/src/nix-build/nix-build.cc#L330).
