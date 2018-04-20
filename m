From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 5.2.8 -> 5.2.10
Date: Fri, 20 Apr 2018 05:02:42 +0000
Message-ID: <39182.c382977219@nixpkgs.nixlore.dev>
In-Reply-To: <39182@nixpkgs.nixlore.dev>
References: <39182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39182#issuecomment-382977219
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39182&attempt_id=00c3d785-e25e-4550-84c2-865c517e4cbb)

Attempted: virtualbox

Partial log (click to expand)
```
shrinking /nix/store/k36bnkl63mvk8fr9ib9cr979s03mvcd4-virtualbox-5.2.10/libexec/virtualbox/VBoxVolInfo
shrinking /nix/store/k36bnkl63mvk8fr9ib9cr979s03mvcd4-virtualbox-5.2.10/libexec/virtualbox/VBoxSharedCrOpenGL.so
shrinking /nix/store/k36bnkl63mvk8fr9ib9cr979s03mvcd4-virtualbox-5.2.10/libexec/virtualbox/tstVMM
shrinking RPATHs of ELF executables and libraries in /nix/store/j3sixjzl7j8414km4z9987zbfi793mi7-virtualbox-5.2.10-modsrc
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/j3sixjzl7j8414km4z9987zbfi793mi7-virtualbox-5.2.10-modsrc
/nix/store/j3sixjzl7j8414km4z9987zbfi793mi7-virtualbox-5.2.10-modsrc/build_in_tmp: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/j3sixjzl7j8414km4z9987zbfi793mi7-virtualbox-5.2.10-modsrc...
shrinking RPATHs of ELF executables and libraries in /nix/store/j3sixjzl7j8414km4z9987zbfi793mi7-virtualbox-5.2.10-modsrc
postPatchMkspecs
```
