From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reorganization of "altcoins"
Date: Wed, 19 Apr 2017 19:41:17 +0000
Message-ID: <25025.c295407985@nixpkgs.nixlore.dev>
In-Reply-To: <25025@nixpkgs.nixlore.dev>
References: <25025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25025#issuecomment-295407985
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds pretty reasonable. We do have the related problem that ```all-packages.nix``` has gotten really huge. I don't know of a good solution to it but probably we'll need to split up in some way. Anyway, I don't think 10-20 extra lines is going to make anything much worse.

I do find the naming of some of the directories a little hard to remember. For instance games go in ```pkgs/games```, but emulators go in ```pkgs/misc/emulators```. Both emulators and games are almost always considered "applications" but they don't live in ```pkgs/applications``` even though we even have a directory names ```pkgs/applications/misc```. Does anyone know of any standard for directory names in nixpkgs? I couldn't find anything.
