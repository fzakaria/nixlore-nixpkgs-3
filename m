From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svgcleaner: 0.9.1 -> 0.9.2
Date: Sat, 06 Jan 2018 20:44:06 +0000
Message-ID: <33538.r87084152@nixpkgs.nixlore.dev>
In-Reply-To: <33538@nixpkgs.nixlore.dev>
References: <33538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33538#pullrequestreview-87084152
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
installing
dyld: Library not loaded: /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation
  Referenced from: /nix/store/rfhvx1ws2ak90yk14lq89c4nwkf1bfjb-cargo-0.22.0/bin/.cargo-wrapped
  Reason: no suitable image found.  Did find:
	/System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation: file system sandbox blocked stat()
	/System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation: file system sandbox blocked stat()
/nix/store/zsn4rc9p48hsq6a53357fmk314b0ahg4-stdenv-darwin/setup: line 1253: 19181 Abort trap: 6           cargo vendor
builder for '/nix/store/d08f2aaykvcrhbf4bw4li9rnazg75ax2-svgcleaner-0.9.2-vendor.drv' failed with exit code 134
cannot build derivation '/nix/store/wyx553vjq6bdkx62m75w0hxxk5g8ym67-svgcleaner-0.9.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/wyx553vjq6bdkx62m75w0hxxk5g8ym67-svgcleaner-0.9.2.drv' failed
```
