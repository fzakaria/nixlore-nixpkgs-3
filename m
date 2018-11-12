From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-filters: add all needed execve runtime paths
Date: Mon, 12 Nov 2018 17:25:19 +0000
Message-ID: <50277.c437963466@nixpkgs.nixlore.dev>
In-Reply-To: <50277@nixpkgs.nixlore.dev>
References: <50277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50277#issuecomment-437963466
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50277&attempt_id=46e52caa-5166-4f38-9db3-d668590c2345)

Attempted: cups-filters

Partial log (click to expand)
```
/nix/store/wr4km614h3nz0rn6v2c4mpy5k8llvn17-cups-filters-1.20.4/lib/cups/filter/.imageubrltoindexv3-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
/nix/store/wr4km614h3nz0rn6v2c4mpy5k8llvn17-cups-filters-1.20.4/lib/cups/filter/.imagetops-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/wr4km614h3nz0rn6v2c4mpy5k8llvn17-cups-filters-1.20.4/lib/cups/filter/.imagetobrf-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
/nix/store/wr4km614h3nz0rn6v2c4mpy5k8llvn17-cups-filters-1.20.4/lib/cups/filter/.gstopxl-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/wr4km614h3nz0rn6v2c4mpy5k8llvn17-cups-filters-1.20.4/lib/cups/filter/.gstopdf-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/wr4km614h3nz0rn6v2c4mpy5k8llvn17-cups-filters-1.20.4/lib/cups/filter/.brftopagedbrf-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
/nix/store/wr4km614h3nz0rn6v2c4mpy5k8llvn17-cups-filters-1.20.4/lib/cups/filter/.brftoembosser-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/wr4km614h3nz0rn6v2c4mpy5k8llvn17-cups-filters-1.20.4...
moving /nix/store/wr4km614h3nz0rn6v2c4mpy5k8llvn17-cups-filters-1.20.4/sbin/* to /nix/store/wr4km614h3nz0rn6v2c4mpy5k8llvn17-cups-filters-1.20.4/bin
/nix/store/wr4km614h3nz0rn6v2c4mpy5k8llvn17-cups-filters-1.20.4
```
