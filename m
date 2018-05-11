From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] virtualbox: 5.2.10 -> 5.2.12
Date: Fri, 11 May 2018 04:33:15 +0000
Message-ID: <40313.c388256983@nixpkgs.nixlore.dev>
In-Reply-To: <40313@nixpkgs.nixlore.dev>
References: <40313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40313#issuecomment-388256983
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40313&attempt_id=8453fed6-ea0e-49fb-8340-2b81991dfa2e)

Attempted: virtualbox

Partial log (click to expand)
```
shrinking /nix/store/6769l9s88jlcv3qgxpjsfr1ybkq3yvvb-virtualbox-5.2.12/libexec/virtualbox/VBoxDD2R0.debug
wrong ELF type
shrinking RPATHs of ELF executables and libraries in /nix/store/ihj9lhbfik6svjckbsgiaicawi85vmh5-virtualbox-5.2.12-modsrc
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/ihj9lhbfik6svjckbsgiaicawi85vmh5-virtualbox-5.2.12-modsrc
/nix/store/ihj9lhbfik6svjckbsgiaicawi85vmh5-virtualbox-5.2.12-modsrc/build_in_tmp: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/ihj9lhbfik6svjckbsgiaicawi85vmh5-virtualbox-5.2.12-modsrc...
shrinking RPATHs of ELF executables and libraries in /nix/store/ihj9lhbfik6svjckbsgiaicawi85vmh5-virtualbox-5.2.12-modsrc
postPatchMkspecs
/nix/store/6769l9s88jlcv3qgxpjsfr1ybkq3yvvb-virtualbox-5.2.12
```
