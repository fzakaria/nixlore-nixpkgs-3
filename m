From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxd: 2.16 -> 3.0.0; fixes build
Date: Sat, 14 Apr 2018 10:16:50 +0000
Message-ID: <38929.c381318970@nixpkgs.nixlore.dev>
In-Reply-To: <38929@nixpkgs.nixlore.dev>
References: <38929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38929#issuecomment-381318970
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38929&attempt_id=0f899e54-0d3b-41a7-aa81-f9a578e4e6eb)

Attempted: lxd

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/ipfny8qd53rviw859ilaby29chzsy04y-lxd-3.0.0
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/ipfny8qd53rviw859ilaby29chzsy04y-lxd-3.0.0
/nix/store/ipfny8qd53rviw859ilaby29chzsy04y-lxd-3.0.0/share/go/src/github.com/lxc/lxd/test/perf.sh: interpreter directive changed from "/bin/sh -eu" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh -eu"
/nix/store/ipfny8qd53rviw859ilaby29chzsy04y-lxd-3.0.0/share/go/src/github.com/lxc/lxd/test/main.sh: interpreter directive changed from "/bin/sh -eu" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh -eu"
/nix/store/ipfny8qd53rviw859ilaby29chzsy04y-lxd-3.0.0/share/go/src/github.com/lxc/lxd/test/extras/stresstest.sh: interpreter directive changed from "/bin/bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/ipfny8qd53rviw859ilaby29chzsy04y-lxd-3.0.0/share/go/src/github.com/lxc/lxd/test/extras/speedtest_delete.sh: interpreter directive changed from "/bin/bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/ipfny8qd53rviw859ilaby29chzsy04y-lxd-3.0.0/share/go/src/github.com/lxc/lxd/test/extras/speedtest_create.sh: interpreter directive changed from "/bin/bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/ipfny8qd53rviw859ilaby29chzsy04y-lxd-3.0.0...
/nix/store/v5q7x2ln0mxjhs9qxj1pbbk4ba2f34yb-lxd-3.0.0-bin
```
