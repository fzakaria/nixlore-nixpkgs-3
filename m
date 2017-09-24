From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.git-dit: Remove me as maintainer
Date: Sun, 24 Sep 2017 13:34:05 +0000
Message-ID: <29735.c331710381@nixpkgs.nixlore.dev>
In-Reply-To: <29735@nixpkgs.nixlore.dev>
References: <29735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29735#issuecomment-331710381
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I also explained on the mailinglist:

You need different phases when applying patches to Cargo.toml.
An example for both phases can be found in exa: https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/misc/exa/default.nix#L41

It should be possible to add a Cargo.lock file in `cargoUpdateHook`.
