From: "Mounium" <Mounium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Chemistry-related commits, jmol init, bumped pymol, avogadro and tidied up all-packages.nix
Date: Wed, 31 Jan 2018 10:46:22 +0000
Message-ID: <31876.c361894731@nixpkgs.nixlore.dev>
In-Reply-To: <31876@nixpkgs.nixlore.dev>
References: <31876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31876#issuecomment-361894731
X-GitHub-Login: Mounium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was quite a bit earlier that I made this pull request and it did build at the then current nixpkgs master. Also, I didn't remember it downloading something outside of nixpkgs, probably it didn't cause a problem then. 

On non-nixos distros I believe that nothing works that need opengl without setting it up (nix doesn't link graphic libraries by default, it tries to find theme inside /run, this is the only non-pure part as far as I know, you can find an issue with a partial solution somewhere that uses the system libs with LD_LIBRARY_PATH, I think). As for the NixOS part, there definitely is some sort of problem, will try to repackage it, but can only do so tomorrow evening. Maybe try to change to a more recent revision of avogadro if you have the time/need it sooner. It's a tricky package, last time I tried it didn't even work on arch linux for some reason
