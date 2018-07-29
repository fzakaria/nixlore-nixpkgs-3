From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Firefox on Darwin
Date: Sun, 29 Jul 2018 04:33:19 +0000
Message-ID: <44186.c408651338@nixpkgs.nixlore.dev>
In-Reply-To: <44186@nixpkgs.nixlore.dev>
References: <44186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44186#issuecomment-408651338
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44186&attempt_id=b0399833-84dc-4ae3-a44f-68930a7cfcd6)

Attempted: libuv, xcbuild

The following builds were skipped because they don't evaluate on x86_64-linux: darwin.objc4

Partial log (click to expand)
```
building '/nix/store/0cp3daxrrdk43rvkcz6njakw77hchgcp-SDKs.drv'...
building '/nix/store/glfg6s8d6dfqshln2qs436w0cf47yw9r-Toolchains.drv'...
building '/nix/store/db0f7yip31rbni09545fsv87ibdrlk6z-Platforms.drv'...
building '/nix/store/j91ss9m3gydx205ydcyfyq1kbrpcx2x2-xcrun.drv'...
building '/nix/store/lw3vpc83ksj8c3pbjmm50j7n34a86h3a-xcodebuild-0.1.2-pre.drv'...
shrinking RPATHs of ELF executables and libraries in /nix/store/i792xr90vkp6bsmy4q9h0zvqghk9ahlh-xcodebuild-0.1.2-pre
patching script interpreter paths in /nix/store/i792xr90vkp6bsmy4q9h0zvqghk9ahlh-xcodebuild-0.1.2-pre
checking for references to /build in /nix/store/i792xr90vkp6bsmy4q9h0zvqghk9ahlh-xcodebuild-0.1.2-pre...
/nix/store/2r1mql4jqwm9ydq4bq8vhhh7b8a1lky5-libuv-1.21.0
/nix/store/i792xr90vkp6bsmy4q9h0zvqghk9ahlh-xcodebuild-0.1.2-pre
```
