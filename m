From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [wip] nixos/lsb.nix: init
Date: Sun, 02 Feb 2020 10:05:53 +0000
Message-ID: <78798.c581119805@nixpkgs.nixlore.dev>
In-Reply-To: <78798@nixpkgs.nixlore.dev>
References: <78798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78798#issuecomment-581119805
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra 
> then what really is the point of running NixOS rather than a conventional Linux distribution?

I disagree. There is point in running NixOS even when `lsb.enable` option exists. We only have to enforce that PR contributor and PR reviewer both have `lsb.enable = false` && `nix.sandbox = true;`.

This option is perfectly fine for end-users as long as contributors have pure systems.
