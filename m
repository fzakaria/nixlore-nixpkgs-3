From: "loafofpiecrust" <loafofpiecrust@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build working standalone executables using racket
Date: Sat, 06 Mar 2021 05:42:53 +0000
Message-ID: <11698.c791878355@nixpkgs.nixlore.dev>
In-Reply-To: <11698@nixpkgs.nixlore.dev>
References: <11698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11698#issuecomment-791878355
X-GitHub-Login: loafofpiecrust
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also get the errors above on NixOS 21.03. This is a major issue for racket since we can't build usable executables and using `steam-run` is not a solution. I've tried using `wrapProgram` and `LD_LIBRARY_PATH` in a flake.nix for building my racket project. I copied the settings from the nix file for the racket executable itself. This gives me a different error: `read failed to read all 108 bytes from file /nix/store/.../bin/.main-wrapped`.
