From: "TealG" <TealG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] idris: Recurse into attrs, fix build and remove unneeded overrides
Date: Mon, 16 Jul 2018 15:35:08 +0000
Message-ID: <43444.c405288687@nixpkgs.nixlore.dev>
In-Reply-To: <43444@nixpkgs.nixlore.dev>
References: <43444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43444#issuecomment-405288687
X-GitHub-Login: TealG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are use cases for idris packages with binaries, however, `build-idris-package` currently does not allow installing these in `$out/bin` (`idris --install` only installs libs). It'd be useful if `build-idris-package` would allow specifying additional commands at the end of the `installPhase` for this purpose.
