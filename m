From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goa: fix and clean
Date: Thu, 09 Aug 2018 22:36:49 +0000
Message-ID: <44846.c411919926@nixpkgs.nixlore.dev>
In-Reply-To: <44846@nixpkgs.nixlore.dev>
References: <44846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44846#issuecomment-411919926
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44846&attempt_id=8fe2ab33-b7c8-4bee-b6d4-c2b341b0117d)

Attempted: goa

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wppafyqq2ijdv8bnjdgk2fnl4s7pmrq8-goa-1.0.0-bin
shrinking /nix/store/wppafyqq2ijdv8bnjdgk2fnl4s7pmrq8-goa-1.0.0-bin/bin/goagen
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wppafyqq2ijdv8bnjdgk2fnl4s7pmrq8-goa-1.0.0-bin/bin
patching script interpreter paths in /nix/store/wppafyqq2ijdv8bnjdgk2fnl4s7pmrq8-goa-1.0.0-bin
checking for references to /build in /nix/store/wppafyqq2ijdv8bnjdgk2fnl4s7pmrq8-goa-1.0.0-bin...
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
/nix/store/wppafyqq2ijdv8bnjdgk2fnl4s7pmrq8-goa-1.0.0-bin
```
