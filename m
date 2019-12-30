From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-containers: Add enableOnBoot option
Date: Mon, 30 Dec 2019 18:23:27 +0000
Message-ID: <76480.c569755673@nixpkgs.nixlore.dev>
In-Reply-To: <76480@nixpkgs.nixlore.dev>
References: <76480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76480#issuecomment-569755673
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Don't quote me out of context like that,

I didn't mean to offend you and that was needlessly polarizing. We're on the same team :) (team Nix)

I'm trying to help you with naming, as you've indicated that it needed attention.

> A container being available to the system is implied when you declare it in your system configuration.

Yes, always *creating* the container is a good idea (or good default*). What should be configurable is after which events to start it.

(* An `enable` option to inhibit even the creation, analogous to https://nixos.org/nixos/options.html#systemd.services.%3Cname%3E.enable might make sense, but that's speculative at this point.)
