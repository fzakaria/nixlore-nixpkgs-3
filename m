From: "va1entin" <va1entin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fileSystems option does not change fstab outside of hardware-configuration.nix
Date: Thu, 27 Oct 2022 16:10:59 +0000
Message-ID: <49337.c1293761751@nixpkgs.nixlore.dev>
In-Reply-To: <49337@nixpkgs.nixlore.dev>
References: <49337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49337#issuecomment-1293761751
X-GitHub-Login: va1entin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @va1entin I wish you had shared your oversight four years ago

I believe my oversight was that I added the entry to a copy of my configuration.nix, not the one NixOS actually consults (`/etc/nixos/configuration.nix`).
That happened because I share a copy of it in a git repository called nixos-config.
I'm not using NixOS anymore for a few years already so I'm afraid I can't try and reproduce this issue.
