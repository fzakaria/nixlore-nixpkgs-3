From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: patch scripts
Date: Tue, 20 Mar 2018 23:21:12 +0000
Message-ID: <37316.c374790504@nixpkgs.nixlore.dev>
In-Reply-To: <37316@nixpkgs.nixlore.dev>
References: <37316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37316#issuecomment-374790504
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37316&attempt_id=395d890c-2f8b-43ae-a987-2b5c7e694766)

Attempted: qutebrowser

Partial log (click to expand)
```
[6786/17597] CXX obj/skia/skia/SkRadialGradient.o
[6787/17597] CXX obj/skia/skia/SkTwoPointConicalGradient.o
[6788/17597] CXX obj/skia/skia/SkLinearGradient.o
[6789/17597] CXX obj/skia/skia/SkBase64.o
[6790/17597] CXX obj/skia/skia/SkTwoPointConicalGradient_gpu.o
building of '/nix/store/zvk6gw7arn169jxccw9sxmji9sg8ivlk-qtwebengine-5.10.1.drv' timed out after 3600 seconds
building of '/nix/store/55m2aczrfs7axs3s7nv8w5a0clrcyp8z-qtwebkit-5.9.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/br7waf6dvmxvy1p8h29wmava3vwy1j28-python3.6-PyQt-5.10.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/1ab7wnrcwmdsrwfqpmyrfqac0naf8qik-qutebrowser-1.2.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/1ab7wnrcwmdsrwfqpmyrfqac0naf8qik-qutebrowser-1.2.0.drv' failed
```
