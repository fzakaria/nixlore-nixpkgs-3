From: "vizanto" <vizanto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Per package CPU optimized CFLAGS
Date: Thu, 07 Feb 2013 23:21:05 +0000
Message-ID: <305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305
X-GitHub-Login: vizanto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Optionally compiling certain packages optimized for your CPU, in a pure way allowing the nix store to be shared across machines would be very nice to have.

Discussion on the mailinglist:
http://lists.science.uu.nl/pipermail/nix-dev/2013-February/010604.html

Make sure `-O${optimizationLevel} -march=native -mtune=native` gets evaluated on the machine requesting a build while allowing build servers to do the actual compiling ( __preferLocalBuild ? )

---
GitHub: https://github.com/NixOS/nixpkgs/issues/305
