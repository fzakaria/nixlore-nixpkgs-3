From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: running `nixos-rebuild switch` in fresh virtualbox image bricks the vm by removing demo user
Date: Sun, 28 Aug 2016 17:00:22 +0000
Message-ID: <14970.c242985758@nixpkgs.nixlore.dev>
In-Reply-To: <14970@nixpkgs.nixlore.dev>
References: <14970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14970#issuecomment-242985758
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Duplicate of #13927

Fixed by 58db7f5

Image can be created with `nix-build '<nixpkgs/nixos/release.nix>' -A ova`

Pls reopen if it turns out I'm wrong.
