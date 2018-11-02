From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] osmium-tool: init at 1.9.1 incl. dependencies
Date: Fri, 02 Nov 2018 10:04:48 +0000
Message-ID: <49429.c435330106@nixpkgs.nixlore.dev>
In-Reply-To: <49429@nixpkgs.nixlore.dev>
References: <49429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49429#issuecomment-435330106
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49429&attempt_id=6969f779-9bb2-4e7e-95b9-d32d03cd0734)

Attempted: protozero, libosmium, osmium-tool

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zilf3ymwszy7d8598ihkclyv6pdn5ax4-osmium-tool-1.9.1
shrinking /nix/store/zilf3ymwszy7d8598ihkclyv6pdn5ax4-osmium-tool-1.9.1/bin/osmium
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zilf3ymwszy7d8598ihkclyv6pdn5ax4-osmium-tool-1.9.1/bin
patching script interpreter paths in /nix/store/zilf3ymwszy7d8598ihkclyv6pdn5ax4-osmium-tool-1.9.1
checking for references to /build in /nix/store/zilf3ymwszy7d8598ihkclyv6pdn5ax4-osmium-tool-1.9.1...
/nix/store/ljd5gvv9lb1kr0q7v58q8xgyxra4rhvh-protozero-1.6.3
/nix/store/b5v6fwmrlj4qpgg0l7cilfz8w130h79d-libosmium-2.14.2
/nix/store/zilf3ymwszy7d8598ihkclyv6pdn5ax4-osmium-tool-1.9.1
```
