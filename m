From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: command-not-found requirements aren't documented
Date: Thu, 31 Dec 2015 07:32:14 +0000
Message-ID: <12044.c168141175@nixpkgs.nixlore.dev>
In-Reply-To: <12044@nixpkgs.nixlore.dev>
References: <12044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12044#issuecomment-168141175
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> "you'll need to add the nixos-unstable channel as root". But isn't that so by default?

I think you need at least `$ sudo nix-channel --update`. The path above certainly does exist when the channels are setup according to the manual.

> I couldn't find "programs.sqlite" on github in the "nixos-unstable" branch anyway.

It's generated from binaries and has no place in source repositories.

> If that email is correct, what exact steps one has to do to resolve this?

Add some channel as root (and call it "nixos") or check it is so already, and update it. IMO `$ man nix-channel` is a good source of how to do it.
