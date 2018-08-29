From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corgi: init at 0.2.3
Date: Wed, 29 Aug 2018 23:19:44 +0000
Message-ID: <45766.c417138510@nixpkgs.nixlore.dev>
In-Reply-To: <45766@nixpkgs.nixlore.dev>
References: <45766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45766#issuecomment-417138510
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45766&attempt_id=c0528651-0845-4836-935f-da7d8cde0de3)

Attempted: corgi

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rjjn5i6pbxcl9w7bzbmvpcks972q4km9-corgi-v0.2.3-bin
shrinking /nix/store/rjjn5i6pbxcl9w7bzbmvpcks972q4km9-corgi-v0.2.3-bin/bin/corgi
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rjjn5i6pbxcl9w7bzbmvpcks972q4km9-corgi-v0.2.3-bin/bin
patching script interpreter paths in /nix/store/rjjn5i6pbxcl9w7bzbmvpcks972q4km9-corgi-v0.2.3-bin
checking for references to /build in /nix/store/rjjn5i6pbxcl9w7bzbmvpcks972q4km9-corgi-v0.2.3-bin...
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
/nix/store/rjjn5i6pbxcl9w7bzbmvpcks972q4km9-corgi-v0.2.3-bin
```
