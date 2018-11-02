From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.contribs.zfc: enable for Coq 8.8
Date: Fri, 02 Nov 2018 10:53:36 +0000
Message-ID: <49635.c435341855@nixpkgs.nixlore.dev>
In-Reply-To: <49635@nixpkgs.nixlore.dev>
References: <49635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49635#issuecomment-435341855
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49635&attempt_id=9320fb37-50fc-4824-8b98-abcc0b4374b0)

Attempted: coqPackages.contribs.zfc

Partial log (click to expand)
```
make[2]: Entering directory '/build/source'
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6c080fw6cdgmpvfa4lcrmf8rad69ry71-coq8.8-zfc-v8.5.0-5-gbba3259
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6c080fw6cdgmpvfa4lcrmf8rad69ry71-coq8.8-zfc-v8.5.0-5-gbba3259/lib
patching script interpreter paths in /nix/store/6c080fw6cdgmpvfa4lcrmf8rad69ry71-coq8.8-zfc-v8.5.0-5-gbba3259
checking for references to /build in /nix/store/6c080fw6cdgmpvfa4lcrmf8rad69ry71-coq8.8-zfc-v8.5.0-5-gbba3259...
/nix/store/6c080fw6cdgmpvfa4lcrmf8rad69ry71-coq8.8-zfc-v8.5.0-5-gbba3259
```
