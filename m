From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] llvmPackages: 5 -> 7 on Linux, keep Darwin at 5 until fixed
Date: Mon, 29 Oct 2018 15:50:45 +0000
Message-ID: <49402.c433963950@nixpkgs.nixlore.dev>
In-Reply-To: <49402@nixpkgs.nixlore.dev>
References: <49402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49402#issuecomment-433963950
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49402&attempt_id=77e43b40-6a3a-4225-9db1-c39f3c9e56f5)

Attempted: mesa

Partial log (click to expand)
```
cannot build derivation '/nix/store/ga3jscq5wjjzm7vkza0776xnd041q8az-apple-framework-ApplicationServices.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/c5ww790x688dbacb25xbd3djsg8dxszh-python2.7-pytest-3.9.2.drv': 19 dependencies couldn't be built
cannot build derivation '/nix/store/6zlvywkmim993jpz37d055n4j2xi9cww-apple-framework-CoreVideo.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/i45kqjs4cvn6840wcv8vnjab7ccir7wy-apple-framework-Foundation.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/11sasaganqszjhj4hxixq8n6w35xlpa5-python2.7-Mako-1.0.7.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/ackxc04k0g3g9qylsl9j5sslpliyhqs3-apple-framework-QuartzCore.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/sdccdnjmv91fgpak47x32p0h6mr9280z-apple-framework-Carbon.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/8ayxhrdkjv8v9l1f859s15hqx2a4y3j8-apple-lib-Xplugin.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/5wb3q53012p5b4j59c7yl79w7rpslvnn-mesa-noglu-18.2.2.drv': 33 dependencies couldn't be built
error: build of '/nix/store/5wb3q53012p5b4j59c7yl79w7rpslvnn-mesa-noglu-18.2.2.drv' failed
```
