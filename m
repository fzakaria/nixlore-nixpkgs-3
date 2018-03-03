From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RDY] Add skim and its vim plugin
Date: Sat, 03 Mar 2018 11:05:54 +0000
Message-ID: <33561.c370139131@nixpkgs.nixlore.dev>
In-Reply-To: <33561@nixpkgs.nixlore.dev>
References: <33561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33561#issuecomment-370139131
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33561&attempt_id=50ce5372-bc5a-4ba3-9b74-078a4adf71ae)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/sjysd2aybigsmkscifka8hf69zifbib2-skim-0.3.2/bin 
patching script interpreter paths in /nix/store/sjysd2aybigsmkscifka8hf69zifbib2-skim-0.3.2
/nix/store/sjysd2aybigsmkscifka8hf69zifbib2-skim-0.3.2/bin/sk-share: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/sjysd2aybigsmkscifka8hf69zifbib2-skim-0.3.2/bin/sk-tmux: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-skim-0.3.2.drv-0 in /nix/store/sjysd2aybigsmkscifka8hf69zifbib2-skim-0.3.2...
shrinking RPATHs of ELF executables and libraries in /nix/store/k816fr8zacf8hmd07h9dvzr7w8x8kvxy-skim-0.3.2-vim
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/k816fr8zacf8hmd07h9dvzr7w8x8kvxy-skim-0.3.2-vim
checking for references to /tmp/nix-build-skim-0.3.2.drv-0 in /nix/store/k816fr8zacf8hmd07h9dvzr7w8x8kvxy-skim-0.3.2-vim...
/nix/store/sjysd2aybigsmkscifka8hf69zifbib2-skim-0.3.2
```
