From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn: 1.10.1 -> 1.12.1
Date: Thu, 01 Nov 2018 22:46:50 +0000
Message-ID: <49616.c435212604@nixpkgs.nixlore.dev>
In-Reply-To: <49616@nixpkgs.nixlore.dev>
References: <49616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49616#issuecomment-435212604
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49616&attempt_id=770c7899-3925-4ad2-93e9-3e0b04ff02f5)

Attempted: yarn, yarn2nix

Partial log (click to expand)
```
Linked yarn2nix
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6y3j3nmfd60mbx9ni2zmyajy936qmdvj-yarn2nix-1.0.0
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6y3j3nmfd60mbx9ni2zmyajy936qmdvj-yarn2nix-1.0.0/bin
patching script interpreter paths in /nix/store/6y3j3nmfd60mbx9ni2zmyajy936qmdvj-yarn2nix-1.0.0
/nix/store/6y3j3nmfd60mbx9ni2zmyajy936qmdvj-yarn2nix-1.0.0/node_modules/yarn2nix/bin/yarn2nix.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/kpixnk51pz0w5c7vbmky78cf2n390mhl-nodejs-8.12.0/bin/node"
checking for references to /build in /nix/store/6y3j3nmfd60mbx9ni2zmyajy936qmdvj-yarn2nix-1.0.0...
/nix/store/2inpf1pb4b4yjjy0a2n681lils2vndb6-yarn-1.12.1
/nix/store/6y3j3nmfd60mbx9ni2zmyajy936qmdvj-yarn2nix-1.0.0
```
