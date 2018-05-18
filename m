From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove all references to absent nixos-prepare-root
Date: Fri, 18 May 2018 14:17:10 +0000
Message-ID: <40723.c390221582@nixpkgs.nixlore.dev>
In-Reply-To: <40723@nixpkgs.nixlore.dev>
References: <40723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40723#issuecomment-390221582
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "magic" is that Nix 2.0 has chroot support, so it's no longer needed to bootstrap the target environment by copying Nix to it.
