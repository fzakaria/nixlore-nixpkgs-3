From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] GNOME 3.16
Date: Mon, 20 Apr 2015 11:12:35 +0000
Message-ID: <7357.c94425481@nixpkgs.nixlore.dev>
In-Reply-To: <7357@nixpkgs.nixlore.dev>
References: <7357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7357#issuecomment-94425481
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman wow, great progress!

I saw the crashes in a qemu vm, by `nixos-rebuild build-vm`. I'm rebuilding now and see if it still happens.

I agree that using `packageOverrides` is the right thing for external packages depending on gnome3. Still, shouldn't one gnome3 package set be self-contained? I see a lot of older gnome3 bleeding into the build when I do `nix-env -f . -iA gnome3_16 --dry-run` without the override.
