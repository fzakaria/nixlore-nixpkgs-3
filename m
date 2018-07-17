From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: do jumbo builds
Date: Tue, 17 Jul 2018 12:56:31 +0000
Message-ID: <43658.c405572106@nixpkgs.nixlore.dev>
In-Reply-To: <43658@nixpkgs.nixlore.dev>
References: <43658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43658#issuecomment-405572106
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43658&attempt_id=5c8e1115-261d-423d-9b3c-56b11cddbfaa)

Attempted: chromium

Partial log (click to expand)
```
[4421/19699] CXX obj/third_party/angle/libANGLE/Device.o
[4422/19699] CXX obj/third_party/angle/libANGLE/Error.o
[4423/19699] CXX obj/third_party/angle/libANGLE/Fence.o
[4424/19699] CXX obj/third_party/angle/libANGLE/Display.o
[4425/19699] CXX obj/third_party/angle/libANGLE/Context_gles_1_0.o
[4426/19699] CXX obj/third_party/angle/libANGLE/Framebuffer.o
[4427/19699] CXX obj/third_party/angle/libANGLE/HandleAllocator.o
building of '/nix/store/9c35n200x682fpbc4l51sp80gkrdkxl1-chromium-67.0.3396.99.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/cf2na67i201aj0rr4a0d311d1c0a9b9r-chromium-67.0.3396.99.drv': 1 dependencies couldn't be built
error: build of '/nix/store/cf2na67i201aj0rr4a0d311d1c0a9b9r-chromium-67.0.3396.99.drv' failed
```
