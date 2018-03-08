From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] json2hcl: init at 0.0.6
Date: Thu, 08 Mar 2018 15:38:23 +0000
Message-ID: <36482.c371524558@nixpkgs.nixlore.dev>
In-Reply-To: <36482@nixpkgs.nixlore.dev>
References: <36482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36482#issuecomment-371524558
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36482&attempt_id=20658b10-95a0-4e4b-8aad-2db6f62f6b13)

Partial log (click to expand)
```
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/dck3jyklnk68qjnrqpbhxfqrcafvj08r-json2hcl-0.0.6-bin/bin 
patching script interpreter paths in /nix/store/dck3jyklnk68qjnrqpbhxfqrcafvj08r-json2hcl-0.0.6-bin
checking for references to /tmp/nix-build-json2hcl-0.0.6.drv-0 in /nix/store/dck3jyklnk68qjnrqpbhxfqrcafvj08r-json2hcl-0.0.6-bin...
cannot find section .dynamic
shrinking RPATHs of ELF executables and libraries in /nix/store/ymnk8l4m8z7wpyn1f7pnamklnia63f0h-json2hcl-0.0.6
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/ymnk8l4m8z7wpyn1f7pnamklnia63f0h-json2hcl-0.0.6
checking for references to /tmp/nix-build-json2hcl-0.0.6.drv-0 in /nix/store/ymnk8l4m8z7wpyn1f7pnamklnia63f0h-json2hcl-0.0.6...
/nix/store/dck3jyklnk68qjnrqpbhxfqrcafvj08r-json2hcl-0.0.6-bin
```
