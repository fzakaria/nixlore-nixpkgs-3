From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Port gnome3 like tests to python and udisks2
Date: Wed, 06 Nov 2019 01:01:17 +0000
Message-ID: <72860.c550093085@nixpkgs.nixlore.dev>
In-Reply-To: <72860@nixpkgs.nixlore.dev>
References: <72860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72860#issuecomment-550093085
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar I've added a `gnome-installed-tests.nix` with the function and the tests.
That does make all the tests under `nixosTests.gnome-installed-tests.*`.

Would you prefer having everything in one file like I've done, or perhaps the `colord = makeGnomeInstalledTests` could be split out?
