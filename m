From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromedriver: 2.41 -> 2.42
Date: Tue, 25 Sep 2018 14:50:07 +0000
Message-ID: <47329.c424375293@nixpkgs.nixlore.dev>
In-Reply-To: <47329@nixpkgs.nixlore.dev>
References: <47329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47329#issuecomment-424375293
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47329&attempt_id=0d97972b-12d5-42b7-be66-aa35e8918972)

Attempted: chromedriver

Partial log (click to expand)
```
  /nix/store/3v0k8wbj98d1payzmlibnjshgr2ijdnw-chromedriver_mac64.zip
copying path '/nix/store/3v0k8wbj98d1payzmlibnjshgr2ijdnw-chromedriver_mac64.zip' from 'https://cache.nixos.org'...
building '/nix/store/yw5jsyzf430bmd3qfd84mjsrfqrvx20i-chromedriver-2.42.drv'...
/nix/store/ky61xm4xhialdbf2mbjlv8njdcz4x4vh-cctools-binutils-darwin-wrapper/nix-support/setup-hook: fork: retry: Resource temporarily unavailable
/nix/store/ky61xm4xhialdbf2mbjlv8njdcz4x4vh-cctools-binutils-darwin-wrapper/nix-support/setup-hook: fork: retry: Resource temporarily unavailable
/nix/store/ky61xm4xhialdbf2mbjlv8njdcz4x4vh-cctools-binutils-darwin-wrapper/nix-support/setup-hook: fork: retry: Resource temporarily unavailable
/nix/store/ky61xm4xhialdbf2mbjlv8njdcz4x4vh-cctools-binutils-darwin-wrapper/nix-support/setup-hook: fork: retry: Resource temporarily unavailable
/nix/store/ky61xm4xhialdbf2mbjlv8njdcz4x4vh-cctools-binutils-darwin-wrapper/nix-support/setup-hook: fork: Resource temporarily unavailable
builder for '/nix/store/yw5jsyzf430bmd3qfd84mjsrfqrvx20i-chromedriver-2.42.drv' failed with exit code 254
error: build of '/nix/store/yw5jsyzf430bmd3qfd84mjsrfqrvx20i-chromedriver-2.42.drv' failed
```
