From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bat: fix build on darwin
Date: Sat, 03 Nov 2018 00:11:05 +0000
Message-ID: <49661.c435543549@nixpkgs.nixlore.dev>
In-Reply-To: <49661@nixpkgs.nixlore.dev>
References: <49661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49661#issuecomment-435543549
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49661&attempt_id=5acce40b-0751-4b9e-a596-ed833909718d)

Attempted: bat

Partial log (click to expand)
```
copying path '/nix/store/61lqb1xj5l41b4n15n4m6243m8482a12-apple-framework-Security' from 'https://cache.nixos.org'...
copying path '/nix/store/v5g7why1d7vi5yl907caxh3rn65wc2rk-cargo-1.30.0' from 'https://cache.nixos.org'...
building '/nix/store/4k30h32d55793g7p093vf8n987ny4vir-bat-0.8.0.drv'...
/nix/store/ic9jk332yd71lwvgdwsi8jh4jjmw5j63-cctools-binutils-darwin-wrapper/nix-support/setup-hook: fork: retry: Resource temporarily unavailable
/nix/store/ic9jk332yd71lwvgdwsi8jh4jjmw5j63-cctools-binutils-darwin-wrapper/nix-support/setup-hook: fork: retry: Resource temporarily unavailable
/nix/store/ic9jk332yd71lwvgdwsi8jh4jjmw5j63-cctools-binutils-darwin-wrapper/nix-support/setup-hook: fork: retry: Resource temporarily unavailable
/nix/store/ic9jk332yd71lwvgdwsi8jh4jjmw5j63-cctools-binutils-darwin-wrapper/nix-support/setup-hook: fork: retry: Resource temporarily unavailable
/nix/store/ic9jk332yd71lwvgdwsi8jh4jjmw5j63-cctools-binutils-darwin-wrapper/nix-support/setup-hook: fork: Resource temporarily unavailable
builder for '/nix/store/4k30h32d55793g7p093vf8n987ny4vir-bat-0.8.0.drv' failed with exit code 254
error: build of '/nix/store/4k30h32d55793g7p093vf8n987ny4vir-bat-0.8.0.drv' failed
```
