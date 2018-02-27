From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] galen: 2.3.0 -> 2.3.6
Date: Tue, 27 Feb 2018 02:54:37 +0000
Message-ID: <35699.c368729701@nixpkgs.nixlore.dev>
In-Reply-To: <35699@nixpkgs.nixlore.dev>
References: <35699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35699#issuecomment-368729701
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35699&attempt_id=ead2cc1d-a00a-41cc-8b23-41c6d2d61928)

Partial log (click to expand)
```
building
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sp59abnhzpg7zdn66207wizb57dy4fxx-galen-2.3.6
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/sp59abnhzpg7zdn66207wizb57dy4fxx-galen-2.3.6/bin 
patching script interpreter paths in /nix/store/sp59abnhzpg7zdn66207wizb57dy4fxx-galen-2.3.6
/nix/store/sp59abnhzpg7zdn66207wizb57dy4fxx-galen-2.3.6/bin/galen: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-galen-2.3.6.drv-0 in /nix/store/sp59abnhzpg7zdn66207wizb57dy4fxx-galen-2.3.6...
/nix/store/sp59abnhzpg7zdn66207wizb57dy4fxx-galen-2.3.6
```
