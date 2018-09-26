From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nheko: 0.6.0 -> 0.6.1
Date: Wed, 26 Sep 2018 19:29:16 +0000
Message-ID: <47402.c424840840@nixpkgs.nixlore.dev>
In-Reply-To: <47402@nixpkgs.nixlore.dev>
References: <47402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47402#issuecomment-424840840
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47402&attempt_id=d8b7e3e6-beac-417f-9fe2-6c48855a1e24)

Attempted: nheko

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/760f0rjc2x0fcyzwqjjy5npbf9gisjqk-nheko-0.6.1
shrinking /nix/store/760f0rjc2x0fcyzwqjjy5npbf9gisjqk-nheko-0.6.1/bin/nheko
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/760f0rjc2x0fcyzwqjjy5npbf9gisjqk-nheko-0.6.1/bin
patching script interpreter paths in /nix/store/760f0rjc2x0fcyzwqjjy5npbf9gisjqk-nheko-0.6.1
checking for references to /build in /nix/store/760f0rjc2x0fcyzwqjjy5npbf9gisjqk-nheko-0.6.1...
postPatchMkspecs
/nix/store/760f0rjc2x0fcyzwqjjy5npbf9gisjqk-nheko-0.6.1
```
