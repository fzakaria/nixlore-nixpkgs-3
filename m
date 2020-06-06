From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RDY] neovim-unwrapped: ease hacking/development
Date: Sat, 06 Jun 2020 06:21:15 +0000
Message-ID: <75164.c639992353@nixpkgs.nixlore.dev>
In-Reply-To: <75164@nixpkgs.nixlore.dev>
References: <75164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75164#issuecomment-639992353
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto maybe it'll be more appropriate to share your Neovim's `shell.nix` in the WiKi? Then perhaps it'll be nice to see a link to it in the derivation. But I tend to think that Nixpkgs should target users and not developers, with all due respect :). What bothers me is that this PR doesn't make it _completely_ trivial to setup a `shell.nix` for Neovim development, and a complete `shell.nic` is still required for someone to either write themselves or copy. Hence I tend to think it's worth to putting all of this information in 1 place and not make the derivation more complex then it is.
