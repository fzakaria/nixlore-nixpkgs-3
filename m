From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 17.09.2253.559ebb7ed02 image, both minimal and graphical, fail installation with: `changing mode of '/nix/store/[...]-update-users-groups.pl' to 100444: Read-only file system`
Date: Sat, 02 Dec 2017 14:30:09 +0000
Message-ID: <32242.c348695651@nixpkgs.nixlore.dev>
In-Reply-To: <32242@nixpkgs.nixlore.dev>
References: <32242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32242#issuecomment-348695651
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh oh. It seems that hydra-built `nixos-minimal-17.09.2249.6b8833df272-x86_64-linux.iso`  is broken too.

That's a bother.

Downloaded it from there: https://hydra.nixos.org/build/65188560

* * * 

Hydra-built f9390d652f9 works.

 * https://hydra.nixos.org/build/65123888
     * https://hydra.nixos.org/build/65123888/download/1/nixos-minimal-17.09.2241.f9390d652f9-x86_64-linux.iso
