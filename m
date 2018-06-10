From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pdf2image: init at 0.1.13
Date: Sun, 10 Jun 2018 08:15:45 +0000
Message-ID: <41741.c396030289@nixpkgs.nixlore.dev>
In-Reply-To: <41741@nixpkgs.nixlore.dev>
References: <41741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41741#issuecomment-396030289
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41741&attempt_id=4a601909-bb51-4902-ae57-b5e1552434ad)

Attempted: pythonPackages.pdf2image, python3Packages.pdf2image

Partial log (click to expand)
```
                                                              ^
1 error generated.
[160/219] Linking CXX executable utils/pdffonts
[161/219] Building CXX object utils/CMakeFiles/pdfdetach.dir/parseargs.cc.o
[162/219] Building CXX object utils/CMakeFiles/pdfunite.dir/pdfunite.cc.o
ninja: build stopped: subcommand failed.
builder for '/nix/store/q86lvqzx0jrbpcj7zq02k3jbw34gn2mw-poppler-utils-0.65.0.drv' failed with exit code 1
cannot build derivation '/nix/store/b7n81480qhnk1lnc9b3vjr91mjza8clp-python2.7-pdf2image-0.1.13.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wfx5ww0lw4bc0d27rdd92fbhngwc1ckh-python3.6-pdf2image-0.1.13.drv': 1 dependencies couldn't be built
error: build of '/nix/store/b7n81480qhnk1lnc9b3vjr91mjza8clp-python2.7-pdf2image-0.1.13.drv', '/nix/store/wfx5ww0lw4bc0d27rdd92fbhngwc1ckh-python3.6-pdf2image-0.1.13.drv' failed
```
