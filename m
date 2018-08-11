From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] add derivation for the virtualbox oracle extension pack
Date: Sat, 11 Aug 2018 16:12:32 +0000
Message-ID: <44896.c412284876@nixpkgs.nixlore.dev>
In-Reply-To: <44896@nixpkgs.nixlore.dev>
References: <44896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44896#issuecomment-412284876
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's your opinion on adding the vbox-test.nix file mentioned in the PR description too, so somebody doing changes can locally run these tests (or a variant of the already existing virtualbox test, but calling it with virtualboxWithExtpack)

I'm relatively new with NixOS.  This is the first non-trivial PR I've sent recently.  I've seen that there are `pkgs/test/` and `nixos/tests/` directories, but I've never actually looked inside them!  I don't know enough about how the tests work to know whether or not my `vbox-test.nix` file should be added.

It looks like there is a section on [testing](https://nixos.org/nixos/manual/index.html#sec-nixos-tests) in the NixOS manual, so I'll take a look at that and then take a look at the existing VirtualBox tests.
