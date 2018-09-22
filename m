From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: use `nix build` and `nix copy`
Date: Sat, 22 Sep 2018 12:05:50 +0000
Message-ID: <45919.c423739577@nixpkgs.nixlore.dev>
In-Reply-To: <45919@nixpkgs.nixlore.dev>
References: <45919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45919#issuecomment-423739577
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the different options are a pain. I recommend we heed the "EXPERIMENTAL" warning and keep things as they are for now.

Eventually, `nix-build` and `nix build` should converge. I don't know what the plan or timeline is, but that's a discussion for the `nix` repo, not `nixpkgs`...
