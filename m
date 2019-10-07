From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-disk-image: replace nixos-install by nix-env calls
Date: Mon, 07 Oct 2019 15:19:58 +0000
Message-ID: <70027.c539064248@nixpkgs.nixlore.dev>
In-Reply-To: <70027@nixpkgs.nixlore.dev>
References: <70027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70027#issuecomment-539064248
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not in favor of this. The whole point of calling `nixos-install` is to ensure we produce a consistent result.
