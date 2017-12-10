From: "LisannaAtHome" <LisannaAtHome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Intel Parallel Studio stdenv
Date: Sun, 10 Dec 2017 03:25:04 +0000
Message-ID: <32434.c350522374@nixpkgs.nixlore.dev>
In-Reply-To: <32434@nixpkgs.nixlore.dev>
References: <32434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32434#issuecomment-350522374
X-GitHub-Login: LisannaAtHome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Progress update: this is going to take a lot longer than one weekend - the installer is pretty Nix-hostile.  It's a binary executable that unpacks a bunch of other binaries and proceeds to immediately execute them, giving me no chance to intervene and patchelf those binaries.  I think the best course of action is buildFHSChrootEnv.
