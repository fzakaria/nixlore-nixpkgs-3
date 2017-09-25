From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: left reference to nixpkgs repository in /home/fpletz/src/nixpkgs/.git/worktrees/nikpkgs-17.09
Date: Mon, 25 Sep 2017 11:49:02 +0000
Message-ID: <29746.c331857066@nixpkgs.nixlore.dev>
In-Reply-To: <29746@nixpkgs.nixlore.dev>
References: <29746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29746#issuecomment-331857066
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is interesting though why this would fail. I used `nix-build nixos/release.nix -A iso_minimal.x86_64-linux` in a git worktree to build the ISO. This is a valid bug IMHO but not really relevant to the release.
