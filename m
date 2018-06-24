From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rpcs3: 0.0.4-8032 -> 0.0.5-6980
Date: Sun, 24 Jun 2018 16:57:23 +0000
Message-ID: <41414.c399770852@nixpkgs.nixlore.dev>
In-Reply-To: <41414@nixpkgs.nixlore.dev>
References: <41414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41414#issuecomment-399770852
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41414&attempt_id=eb997dbd-7496-49c8-ae1c-adea3d5de4a6)

Attempted: rpcs3

Partial log (click to expand)
```
Submodule 'Vulkan/glslang' (https://github.com/KhronosGroup/glslang.git) registered for path 'Vulkan/glslang'
Submodule 'asmjit' (https://github.com/kobalicek/asmjit) registered for path 'asmjit'
Submodule 'llvm' (https://github.com/RPCS3/llvm) registered for path 'llvm'
error: key does not contain a section: .url
builder for '/nix/store/1qqqphkym0ld75ndbnl299wfqx428lx5-rpcs3-81e5f3b.drv' failed with exit code 1
copying path '/nix/store/465dz0hdxvcr19b1nhgagqpdzv6xm90c-ffmpeg-3.4.2' from 'https://cache.nixos.org'...
copying path '/nix/store/mdrf80cpdl2l1a7lqykz7x6hgbm8s9m0-ffmpeg-3.4.2-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/qjlrl3lsxjn9gnyl8f9i1ka8mv3pavnw-ffmpeg-3.4.2-dev' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/3wpc56sprf4ycqys7qxr2k84jil3yda2-rpcs3-0.0.5-6980-81e5f3b7f.drv': 1 dependencies couldn't be built
error: build of '/nix/store/3wpc56sprf4ycqys7qxr2k84jil3yda2-rpcs3-0.0.5-6980-81e5f3b7f.drv' failed
```
