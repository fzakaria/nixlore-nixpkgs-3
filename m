From: "rsmaior" <rsmaior@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gdal-1.11.2 recipe should countain openssl as a dependency
Date: Sun, 12 Apr 2015 23:58:55 +0000
Message-ID: <7352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7352
X-GitHub-Login: rsmaior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was failing to compile gdal, it was complaining about bin/ld being not able find -lssl and -lcrypto

 ttuegel helped me on irc and pointed out openssl as a dependency.

Here you can see the recipe at master:
https://github.com/NixOS/nixpkgs/blob/release-14.12/pkgs/development/libraries/gdal/default.nix#L29

Obs.: I just added openssl between {} and inside buildInputs as a parameter and gdal builded.

Obs2: this is my first bug login in github and first Nix usage and I could not miss the opportunity to say congrats for this nice piece of software.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7352
