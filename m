From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gildas: 20180601_a -> 20180701_a
Date: Wed, 25 Jul 2018 18:16:27 +0000
Message-ID: <42885.c407847798@nixpkgs.nixlore.dev>
In-Reply-To: <42885@nixpkgs.nixlore.dev>
References: <42885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42885#issuecomment-407847798
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42885&attempt_id=7c90c367-bbd8-4180-b47a-bdecc7cc8fcc)

Attempted: gildas

Partial log (click to expand)
```
clang-5.0: warning: argument unused during compilation: '-isystem /nix/store/chf6i0r2hpzj6shqsx6am8kz7wvhxfj0-printproto-1.0.5/include' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '-isystem /nix/store/chf6i0r2hpzj6shqsx6am8kz7wvhxfj0-printproto-1.0.5/include' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '-isystem /nix/store/fdaqx6vs0896szg7x5gxcqq1ab3qmahl-cfitsio-3.430/include' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '-isystem /nix/store/fdaqx6vs0896szg7x5gxcqq1ab3qmahl-cfitsio-3.430/include' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '-isystem /nix/store/hh6ipy402727sg8nc2kmhhys68arkgkz-python-2.7.15-env/include' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '-isystem /nix/store/hh6ipy402727sg8nc2kmhhys68arkgkz-python-2.7.15-env/include' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '-F/nix/store/f74z6vd3fxi15wg4i1b5w3v5ib3ps8nm-CF-osx-10.10.5/Library/Frameworks' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '-F/nix/store/f74z6vd3fxi15wg4i1b5w3v5ib3ps8nm-CF-osx-10.10.5/Library/Frameworks' [-Wunused-command-line-argument]
building of '/nix/store/qlbav4qdzsahl7z2472gdz6ddkglbzcy-gildas-20180701_a.drv' timed out after 3600 seconds
[31;1merror:[0m build of '/nix/store/qlbav4qdzsahl7z2472gdz6ddkglbzcy-gildas-20180701_a.drv' failed
```
