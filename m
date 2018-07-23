From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circleci-cli: 2018-05-12 -> 0.1.0
Date: Mon, 23 Jul 2018 07:58:36 +0000
Message-ID: <44000.c406972803@nixpkgs.nixlore.dev>
In-Reply-To: <44000@nixpkgs.nixlore.dev>
References: <44000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44000#issuecomment-406972803
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44000&attempt_id=877f9b3e-f457-41c4-83bb-ed0ef619a6ea)

Attempted: circleci-cli

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/82wxfb1zj2kbj44x2rfw9h9zw7alc28z-circleci-cli-0.1.0
strip is /nix/store/h0nc84ybvb8g724fwysvcghh1675wjli-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/82wxfb1zj2kbj44x2rfw9h9zw7alc28z-circleci-cli-0.1.0/bin
patching script interpreter paths in /nix/store/82wxfb1zj2kbj44x2rfw9h9zw7alc28z-circleci-cli-0.1.0
/nix/store/82wxfb1zj2kbj44x2rfw9h9zw7alc28z-circleci-cli-0.1.0/bin/circleci: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xlv8nwq2cbxm2yancb3yk3424ziyb91q-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/82wxfb1zj2kbj44x2rfw9h9zw7alc28z-circleci-cli-0.1.0...
/nix/store/82wxfb1zj2kbj44x2rfw9h9zw7alc28z-circleci-cli-0.1.0
```
