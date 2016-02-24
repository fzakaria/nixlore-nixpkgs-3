From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Grub config corrupted rendering system unbootable
Date: Wed, 24 Feb 2016 15:00:49 +0000
Message-ID: <12949.c188292272@nixpkgs.nixlore.dev>
In-Reply-To: <12949@nixpkgs.nixlore.dev>
References: <12949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12949#issuecomment-188292272
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We literally have a nixpkgs that can practically brick a system - I don't think "don't worry, it will get fixed eventually" is good enough here. I'm willing to take a breakage that lets me use a previous generation, but this goes beyond even that. @domenkozar, this isn't about using `HEAD`, this is in the latest release of `nixos-unstable`.

@mdorman thanks for the offer, I managed to eventually get it to boot with the GRUB REPL.
