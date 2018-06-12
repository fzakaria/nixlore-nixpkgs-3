From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: 0.2.2 -> 0.3.0
Date: Tue, 12 Jun 2018 08:30:02 +0000
Message-ID: <41873.c396509621@nixpkgs.nixlore.dev>
In-Reply-To: <41873@nixpkgs.nixlore.dev>
References: <41873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41873#issuecomment-396509621
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41873&attempt_id=8ae0ccea-6b71-4dd5-8390-aae9717a9428)

Attempted: neovim

Partial log (click to expand)
```
  cmake/FindIconv.cmake:18 (libfind_process)
  CMakeLists.txt:433 (find_package)


-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-neovim-unwrapped-0.3.0.drv-0/source/build/CMakeFiles/CMakeOutput.log".
See also "/tmp/nix-build-neovim-unwrapped-0.3.0.drv-0/source/build/CMakeFiles/CMakeError.log".
builder for '/nix/store/0pbwr0wqk2ldbfanhkdz30i1r6aymwbg-neovim-unwrapped-0.3.0.drv' failed with exit code 1
cannot build derivation '/nix/store/qz1a203n45y8zy2fifb8q68lmhdrm1bd-neovim-0.3.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/qz1a203n45y8zy2fifb8q68lmhdrm1bd-neovim-0.3.0.drv' failed
```
