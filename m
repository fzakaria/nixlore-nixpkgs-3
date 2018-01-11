From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-edge: 17.12.0 -> 18.01.0
Date: Thu, 11 Jan 2018 16:31:47 +0000
Message-ID: <33746.r88222680@nixpkgs.nixlore.dev>
In-Reply-To: <33746@nixpkgs.nixlore.dev>
References: <33746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33746#pullrequestreview-88222680
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
patching sources
configuring
no configure script, doing nothing
building
dyld: Library not loaded: @rpath/CoreFoundation.framework/Versions/A/CoreFoundation
  Referenced from: /nix/store/yr9jqvwbpndlkclkzl22x87rhw6sq8gf-go-1.9.2/share/go/bin/.go-wrapped
  Reason: no suitable image found.  Did find:
	/System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation: file system sandbox blocked stat()
builder for '/nix/store/dbbsq16k3g5c3npwy1bks885x77cv59x-docker-18.01.0-ce.drv' failed with exit code 134
error: build of '/nix/store/dbbsq16k3g5c3npwy1bks885x77cv59x-docker-18.01.0-ce.drv' failed
```
