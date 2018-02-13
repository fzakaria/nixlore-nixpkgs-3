From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to build a mirror of cache.nixos.org or anything else to speed up nixos-install?
Date: Tue, 13 Feb 2018 13:43:29 +0000
Message-ID: <32659.c365270140@nixpkgs.nixlore.dev>
In-Reply-To: <32659@nixpkgs.nixlore.dev>
References: <32659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32659#issuecomment-365270140
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix copy` is not affected by `max-jobs`. It does use a thread pool but the number of threads is not configurable.
