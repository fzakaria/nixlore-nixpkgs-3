From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] closurecompiler: 20180805 -> 20180910
Date: Wed, 31 Oct 2018 19:28:04 +0000
Message-ID: <48529.c434817293@nixpkgs.nixlore.dev>
In-Reply-To: <48529@nixpkgs.nixlore.dev>
References: <48529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48529#issuecomment-434817293
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48529&attempt_id=ef50c26c-1507-4e5d-a4ec-d6bfe0633c7b)

Attempted: emscripten, faust2

Partial log (click to expand)
```
/nix/store/g0d5bxm2rk0mnd3nsdhykki5jf8v6v0j-faust-2.5.23/bin/encoderunitypackage: interpreter directive changed from " /bin/bash -e" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash -e"
/nix/store/g0d5bxm2rk0mnd3nsdhykki5jf8v6v0j-faust-2.5.23/bin/faust2plot: interpreter directive changed from " /bin/bash -e" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash -e"
/nix/store/g0d5bxm2rk0mnd3nsdhykki5jf8v6v0j-faust-2.5.23/bin/sound2reader: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/g0d5bxm2rk0mnd3nsdhykki5jf8v6v0j-faust-2.5.23/bin/faustoptflags: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/g0d5bxm2rk0mnd3nsdhykki5jf8v6v0j-faust-2.5.23/bin/faust2graph: interpreter directive changed from " /bin/bash -e" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash -e"
/nix/store/g0d5bxm2rk0mnd3nsdhykki5jf8v6v0j-faust-2.5.23/bin/faust2sig: interpreter directive changed from " /bin/bash -e" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash -e"
/nix/store/g0d5bxm2rk0mnd3nsdhykki5jf8v6v0j-faust-2.5.23/bin/faust2sigviewer: interpreter directive changed from " /bin/bash -e" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash -e"
checking for references to /build in /nix/store/g0d5bxm2rk0mnd3nsdhykki5jf8v6v0j-faust-2.5.23...
/nix/store/0j0v79g2ymjynhqizavcgm0i8xiljr1j-emscripten-1.37.36
/nix/store/g0d5bxm2rk0mnd3nsdhykki5jf8v6v0j-faust-2.5.23
```
