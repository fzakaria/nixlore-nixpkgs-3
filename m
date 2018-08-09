From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keybase-gui: 2.3.0 -> 2.5.0
Date: Thu, 09 Aug 2018 08:10:48 +0000
Message-ID: <44705.c411674763@nixpkgs.nixlore.dev>
In-Reply-To: <44705@nixpkgs.nixlore.dev>
References: <44705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44705#issuecomment-411674763
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44705&attempt_id=dfc0c823-84da-4a20-9150-4ca075ddff81)

Attempted: keybase-gui

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/0ibl2idn6vrm5ngrhxxlfn322bzl68vk-keybase-gui-2.5.0-20180807164805.0fda758997
shrinking /nix/store/0ibl2idn6vrm5ngrhxxlfn322bzl68vk-keybase-gui-2.5.0-20180807164805.0fda758997/share/keybase/libffmpeg.so
shrinking /nix/store/0ibl2idn6vrm5ngrhxxlfn322bzl68vk-keybase-gui-2.5.0-20180807164805.0fda758997/share/keybase/Keybase
shrinking /nix/store/0ibl2idn6vrm5ngrhxxlfn322bzl68vk-keybase-gui-2.5.0-20180807164805.0fda758997/share/keybase/libnode.so
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0ibl2idn6vrm5ngrhxxlfn322bzl68vk-keybase-gui-2.5.0-20180807164805.0fda758997/bin 
patching script interpreter paths in /nix/store/0ibl2idn6vrm5ngrhxxlfn322bzl68vk-keybase-gui-2.5.0-20180807164805.0fda758997
/nix/store/0ibl2idn6vrm5ngrhxxlfn322bzl68vk-keybase-gui-2.5.0-20180807164805.0fda758997/share/keybase/post_install.sh: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/bash"
checking for references to /tmp/nix-build-keybase-gui-2.5.0-20180807164805.0fda758997.drv-0 in /nix/store/0ibl2idn6vrm5ngrhxxlfn322bzl68vk-keybase-gui-2.5.0-20180807164805.0fda758997...
/nix/store/0ibl2idn6vrm5ngrhxxlfn322bzl68vk-keybase-gui-2.5.0-20180807164805.0fda758997
```
