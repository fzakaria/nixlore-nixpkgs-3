From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: nixos-generate-config: document all the common things
Date: Tue, 06 Mar 2018 18:52:07 +0000
Message-ID: <36274.c370887589@nixpkgs.nixlore.dev>
In-Reply-To: <36274@nixpkgs.nixlore.dev>
References: <36274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36274#issuecomment-370887589
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this file is getting huge

It is, but it now documents literally everything you commonly need to know about configuring your system after reading the first 12 items of the installation chapter of the manual. All of my `configuration.nix` files (except those that I use for tests) touch all of the mentioned variables. I assume that most people read first 12 items and then start editing `configuration.nix`, so it is the most appropriate place to put all of that.

The part about `nix-env` and `allowUnfree` should still be copied to the manual (actually, to both `nix` and `nixos` manuals), but that's out of scope of this PR.
