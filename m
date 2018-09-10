From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] earlyoom: fix version number
Date: Mon, 10 Sep 2018 12:21:23 +0000
Message-ID: <46481.c419893275@nixpkgs.nixlore.dev>
In-Reply-To: <46481@nixpkgs.nixlore.dev>
References: <46481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46481#issuecomment-419893275
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46481&attempt_id=3108c863-0da0-4933-9f87-4ddaa7c72db3)

Attempted: earlyoom

Partial log (click to expand)
```
  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/w3j9xlgwcczz9bbys3xm7c0ypdbjapzp-earlyoom-0.11
shrinking /nix/store/w3j9xlgwcczz9bbys3xm7c0ypdbjapzp-earlyoom-0.11/bin/earlyoom
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w3j9xlgwcczz9bbys3xm7c0ypdbjapzp-earlyoom-0.11/bin
patching script interpreter paths in /nix/store/w3j9xlgwcczz9bbys3xm7c0ypdbjapzp-earlyoom-0.11
checking for references to /build in /nix/store/w3j9xlgwcczz9bbys3xm7c0ypdbjapzp-earlyoom-0.11...
/nix/store/w3j9xlgwcczz9bbys3xm7c0ypdbjapzp-earlyoom-0.11
```
