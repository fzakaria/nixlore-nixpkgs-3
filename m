From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] virtualbox: 5.2.10 -> 5.2.12
Date: Sat, 12 May 2018 12:48:42 +0000
Message-ID: <40313.c388553015@nixpkgs.nixlore.dev>
In-Reply-To: <40313@nixpkgs.nixlore.dev>
References: <40313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40313#issuecomment-388553015
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40313&attempt_id=ba10b3ff-a935-4879-bffc-e1f2c7726462)

Attempted: virtualbox

Partial log (click to expand)
```
shrinking /nix/store/sa4zfrhwsi2vkyzr9ka9crdzflcxwf2z-virtualbox-5.2.12/libexec/virtualbox/VBoxXPCOMIPCD
shrinking /nix/store/sa4zfrhwsi2vkyzr9ka9crdzflcxwf2z-virtualbox-5.2.12/libexec/virtualbox/VBoxSharedFolders.so
shrinking RPATHs of ELF executables and libraries in /nix/store/rb5f6dlzmgbcd38m7c03zn8kh6h46s12-virtualbox-5.2.12-modsrc
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/rb5f6dlzmgbcd38m7c03zn8kh6h46s12-virtualbox-5.2.12-modsrc
/nix/store/rb5f6dlzmgbcd38m7c03zn8kh6h46s12-virtualbox-5.2.12-modsrc/build_in_tmp: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/rb5f6dlzmgbcd38m7c03zn8kh6h46s12-virtualbox-5.2.12-modsrc...
shrinking RPATHs of ELF executables and libraries in /nix/store/rb5f6dlzmgbcd38m7c03zn8kh6h46s12-virtualbox-5.2.12-modsrc
postPatchMkspecs
/nix/store/sa4zfrhwsi2vkyzr9ka9crdzflcxwf2z-virtualbox-5.2.12
```
