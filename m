From: "comonoid" <comonoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_unknown_hash_algorithm_=E2=80=98sha512=E2=80=99_when_--upgr?= =?utf-8?q?ade_to_16.03?=
Date: Tue, 10 May 2016 13:36:47 +0000
Message-ID: <15349.c218159131@nixpkgs.nixlore.dev>
In-Reply-To: <15349@nixpkgs.nixlore.dev>
References: <15349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15349#issuecomment-218159131
X-GitHub-Login: comonoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All that you adviced me works fine
But all i did by myself caused my system to break ;-)
Now most of commands (nix-env, nix-collect-garbage and nixos-rebuild [...] --upgrade) return
error: creating statement: table ValidPaths has no column named ultimate
Oh... It happened after i installed from hydra.nixos.org/build/34883313
How can i uninstall it (so the system would install some proper nix)?...
# nixos-version
16.03.733.74139a6 (Emu)
# nix-env --version
error: creating statement: table ValidPaths has no column named ultimate
# nix --version
nix (Nix) 1.12pre4591_c879a20
