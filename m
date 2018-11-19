From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add check phase to ninja setup hook
Date: Mon, 19 Nov 2018 01:04:35 +0000
Message-ID: <50527.c439743300@nixpkgs.nixlore.dev>
In-Reply-To: <50527@nixpkgs.nixlore.dev>
References: <50527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50527#issuecomment-439743300
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50527&attempt_id=290a6260-cbe0-4737-a7bc-54352b6a0f28)

Attempted: glib, meson, ninja

Partial log (click to expand)
```
patching file mesonbuild/compilers/compilers.py
patching file mesonbuild/scripts/depfixer.py
applying patch /nix/store/f8hlcmkcwvzamf6iikb7vcz19g4clyhi-a87496addd9160300837aa50193f4798c6f1d251.patch
patching file mesonbuild/compilers/compilers.py
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file mesonbuild/compilers/compilers.py.rej
builder for '/nix/store/0vb7x0jzn1gjczqnacyvrxrpc4c9qq3a-meson-0.48.2.drv' failed with exit code 1
error: build of '/nix/store/0vb7x0jzn1gjczqnacyvrxrpc4c9qq3a-meson-0.48.2.drv' failed
```
