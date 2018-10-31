From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hub: 2.5.1 -> 2.6.0, cleanup a bit
Date: Wed, 31 Oct 2018 18:29:58 +0000
Message-ID: <49503.c434798323@nixpkgs.nixlore.dev>
In-Reply-To: <49503@nixpkgs.nixlore.dev>
References: <49503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49503#issuecomment-434798323
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49503&attempt_id=dc08bcf2-0d95-4b31-b33d-c1faa11a4cd9)

Attempted: gitAndTools.hub

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4y8ajp6yygxzn1ia38l2adxzjzhnjhzj-hub-2.6.0-bin
shrinking /nix/store/4y8ajp6yygxzn1ia38l2adxzjzhnjhzj-hub-2.6.0-bin/bin/hub
gzipping man pages under /nix/store/4y8ajp6yygxzn1ia38l2adxzjzhnjhzj-hub-2.6.0-bin/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4y8ajp6yygxzn1ia38l2adxzjzhnjhzj-hub-2.6.0-bin/bin
patching script interpreter paths in /nix/store/4y8ajp6yygxzn1ia38l2adxzjzhnjhzj-hub-2.6.0-bin
checking for references to /build in /nix/store/4y8ajp6yygxzn1ia38l2adxzjzhnjhzj-hub-2.6.0-bin...
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
/nix/store/4y8ajp6yygxzn1ia38l2adxzjzhnjhzj-hub-2.6.0-bin
```
