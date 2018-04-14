From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxd: 2.16 -> 3.0.0; fixes build
Date: Sat, 14 Apr 2018 10:15:10 +0000
Message-ID: <38929.c381318883@nixpkgs.nixlore.dev>
In-Reply-To: <38929@nixpkgs.nixlore.dev>
References: <38929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38929#issuecomment-381318883
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38929&attempt_id=e337e436-06b6-4706-b8cc-ef02133a837c)

Attempted: lxd

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/mhr8bnqfsf6vn4ixa0ia00w38d7a5w7s-lxd-3.0.0
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/mhr8bnqfsf6vn4ixa0ia00w38d7a5w7s-lxd-3.0.0
/nix/store/mhr8bnqfsf6vn4ixa0ia00w38d7a5w7s-lxd-3.0.0/share/go/src/github.com/lxc/lxd/test/perf.sh: interpreter directive changed from "/bin/sh -eu" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh -eu"
/nix/store/mhr8bnqfsf6vn4ixa0ia00w38d7a5w7s-lxd-3.0.0/share/go/src/github.com/lxc/lxd/test/main.sh: interpreter directive changed from "/bin/sh -eu" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh -eu"
/nix/store/mhr8bnqfsf6vn4ixa0ia00w38d7a5w7s-lxd-3.0.0/share/go/src/github.com/lxc/lxd/test/extras/speedtest_create.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/mhr8bnqfsf6vn4ixa0ia00w38d7a5w7s-lxd-3.0.0/share/go/src/github.com/lxc/lxd/test/extras/speedtest_delete.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/mhr8bnqfsf6vn4ixa0ia00w38d7a5w7s-lxd-3.0.0/share/go/src/github.com/lxc/lxd/test/extras/stresstest.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/mhr8bnqfsf6vn4ixa0ia00w38d7a5w7s-lxd-3.0.0...
/nix/store/axifzg7ad5lfsq6fvswnazpq91yqwgyq-lxd-3.0.0-bin
```
