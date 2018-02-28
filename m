From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosegarden: 17.04 -> 17.12.1
Date: Wed, 28 Feb 2018 04:13:38 +0000
Message-ID: <36002.c369115974@nixpkgs.nixlore.dev>
In-Reply-To: <36002@nixpkgs.nixlore.dev>
References: <36002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36002#issuecomment-369115974
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36002&attempt_id=b2738aae-e207-41d9-b89d-4da8b3c9fd06)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6q311ykga5a001jk8x80whj4cr3jp1y5-rosegarden-17.12.1
shrinking /nix/store/6q311ykga5a001jk8x80whj4cr3jp1y5-rosegarden-17.12.1/bin/rosegarden
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/6q311ykga5a001jk8x80whj4cr3jp1y5-rosegarden-17.12.1/bin 
patching script interpreter paths in /nix/store/6q311ykga5a001jk8x80whj4cr3jp1y5-rosegarden-17.12.1
checking for references to /tmp/nix-build-rosegarden-17.12.1.drv-0 in /nix/store/6q311ykga5a001jk8x80whj4cr3jp1y5-rosegarden-17.12.1...
postPatchMkspecs
postPatchMkspecs
/nix/store/6q311ykga5a001jk8x80whj4cr3jp1y5-rosegarden-17.12.1
```
