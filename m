From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cloud-init: add expression and service
Date: Mon, 01 Dec 2014 12:42:02 +0000
Message-ID: <5196.c65059345@nixpkgs.nixlore.dev>
In-Reply-To: <5196@nixpkgs.nixlore.dev>
References: <5196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5196#issuecomment-65059345
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not opposed to having this in the tree but I just wonder what the benefit is. What can you do with cloudinit that you can't do with NixOps? Wouldn't cloudinit encourage an imperative approach?

Also, to set the hostname and ssh keys, shouldn't this take the cloudinit settings and write them into `configuration.nix`, then running `nixos-rebuild`?
